declare module '@apiverve/patentlookup' {
  export interface patentlookupOptions {
    api_key: string;
    secure?: boolean;
  }

  /**
   * Describes fields the current plan does not unlock. Locked fields arrive as null
   * in `data`; `locked_fields` names them, using dot paths for nested fields.
   * Absent when the plan unlocks everything.
   */
  export interface PremiumInfo {
    message: string;
    upgrade_url: string;
    locked_fields: string[];
  }

  export interface patentlookupResponse {
    status: string;
    error: string | null;
    data: PatentLookupData;
    code?: number;
    premium?: PremiumInfo;
  }


  interface PatentLookupData {
      patentNumber:      null | string;
      type:              null | string;
      kind:              null | string;
      title:             null | string;
      abstract:          null | string;
      grantDate:         Date | null;
      filingDate:        Date | null;
      applicationNumber: null | string;
      claimsCount:       number | null;
      assignees:         Assignee[];
      inventors:         Inventor[];
      primaryCpc:        null | string;
      classifications:   Classification[];
      citedPatentsCount: number | null;
      citedPatents:      CitedPatent[];
      citedByCount:      number | null;
      citedBy:           CitedBy[];
      source:            null | string;
      dataAsOf:          DataAsOf;
  }
  
  interface Assignee {
      name:    null | string;
      country: null | string;
      type:    null | string;
  }
  
  interface CitedBy {
      patentNumber: null | string;
      grantDate:    Date | null;
  }
  
  interface CitedPatent {
      patentNumber: null | string;
      date:         Date | null;
      citedBy:      null;
  }
  
  interface Classification {
      code:  null | string;
      title: null | string;
  }
  
  interface DataAsOf {
      patents:         Date | null;
      maintenanceFees: Date | null;
  }
  
  interface Inventor {
      name:    null | string;
      city:    null | string;
      state:   null | string;
      country: null | string;
  }

  export default class patentlookupWrapper {
    constructor(options: patentlookupOptions);

    execute(callback: (error: any, data: patentlookupResponse | null) => void): Promise<patentlookupResponse>;
    execute(query: Record<string, any>, callback: (error: any, data: patentlookupResponse | null) => void): Promise<patentlookupResponse>;
    execute(query?: Record<string, any>): Promise<patentlookupResponse>;
  }
}
