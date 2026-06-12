/*
 * From logins.sas and persons.sas by Paul Homes (paulhomes/login-query-demo)
 * Demonstrates building XML request templates for SAS Metadata Server queries.
 * The DATA step logic writes well-structured XML using PUT statements.
 * Here we capture both templates to verify the XML structure.
 */

filename loginsreq "./logins-request.xml" lrecl=32767 encoding="utf-8";
filename personsreq "./persons-request.xml" lrecl=32767 encoding="utf-8";

/* Build the Login query XML template */
data _null_;
  file loginsreq;
  put '<GetMetadataObjects>';
  put '  <Reposid>$METAREPOSITORY</Reposid>';
  put '  <Type>Login</Type>';
  put '  <Objects/>';
  put '  <NS>SAS</NS>';
  /* OMI_NOFORMAT (67108864) + OMI_GET_METADATA(256) + OMI_TEMPLATE(4) */
  put '  <Flags>67109124</Flags>';
  put '  <Options>';
  put '    <Templates>';
  put '      <Login Id="" Name="" />';
  put '    </Templates>';
  put '  </Options>';
  put '</GetMetadataObjects>';
run;

/* Build the Person query XML template */
data _null_;
  file personsreq;
  put '<GetMetadataObjects>';
  put '  <Reposid>$METAREPOSITORY</Reposid>';
  put '  <Type>Person</Type>';
  put '  <Objects/>';
  put '  <NS>SAS</NS>';
  /* OMI_NOFORMAT (67108864) + OMI_GET_METADATA(256) + OMI_TEMPLATE(4) */
  put '  <Flags>67109124</Flags>';
  put '  <Options>';
  put '    <Templates>';
  put '      <Person Id="" Name="" />';
  put '    </Templates>';
  put '  </Options>';
  put '</GetMetadataObjects>';
run;

/* Read them back and print to log to verify */
data _null_;
  infile loginsreq truncover;
  input line $200.;
  put 'LOGINS XML: ' line;
run;

data _null_;
  infile personsreq truncover;
  input line $200.;
  put 'PERSONS XML: ' line;
run;

filename loginsreq clear;
filename personsreq clear;
