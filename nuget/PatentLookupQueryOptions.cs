using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.PatentLookup
{
    /// <summary>
    /// Query options for the Patent Lookup API
    /// </summary>
    public class PatentLookupQueryOptions
    {
        /// <summary>
        /// US patent number, for example 11234567, US 11,234,567 B2, D987654 or RE49000
        /// </summary>
        [JsonProperty("patent")]
        public string Patent { get; set; }
    }
}
