openapi: 3.1.0
info:
  title: NHL Bulk Stats (Reports)
  version: "1.0.2-min"
  description: Bulk season stats for skaters and goalies from api.nhle.com/stats/rest.
servers:
  - url: https://api.nhle.com/stats/rest
paths:
  /en/skater/summary:
    get:
      operationId: getSkaterSummary
      summary: Skater season summary (bulk, paginated)
      description: Use cayenneExp like 'seasonId=20242025 and gameTypeId=2'. Use pagination with start/limit.
      parameters:
        - in: query
          name: cayenneExp
          required: true
          schema: { type: string }
          description: Filter expression, e.g. seasonId=YYYYYYYY and gameTypeId=2
        - in: query
          name: factCayenneExp
          required: false
          schema: { type: string }
          description: Optional fact filter, e.g. gamesPlayed>=1
        - in: query
          name: start
          required: false
          schema: { type: integer, minimum: 0, default: 0 }
          description: Pagination start index
        - in: query
          name: limit
          required: false
          schema: { type: integer, default: 500 }
          description: Page size; paginate until returned rows < limit
        - in: query
          name: sort
          required: false
          schema: { type: string }
          description: Optional sort, e.g. points DESC
      responses:
        "200":
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  data:
                    type: array
                    items:
                      type: object
                      additionalProperties: true
                additionalProperties: false
  /en/goalie/summary:
    get:
      operationId: getGoalieSummary
      summary: Goalie season summary (bulk, paginated)
      description: Use cayenneExp like 'seasonId=20242025 and gameTypeId=2'. Use pagination with start/limit.
      parameters:
        - in: query
          name: cayenneExp
          required: true
          schema: { type: string }
        - in: query
          name: factCayenneExp
          required: false
          schema: { type: string }
        - in: query
          name: start
          required: false
          schema: { type: integer, minimum: 0, default: 0 }
        - in: query
          name: limit
          required: false
          schema: { type: integer, default: 500 }
        - in: query
          name: sort
          required: false
          schema: { type: string }
      responses:
        "200":
          description: OK
          content:
            application/json:
              schema:
                type: object
                properties:
                  data:
                    type: array
                    items:
                      type: object
                      additionalProperties: true
                additionalProperties: false
components:
  schemas: {}
