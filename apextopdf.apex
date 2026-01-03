Account acc=[SELECT Id FROM Account WHERE IsDeleted=false LIMIT 1];
String hsCodeHubHtml='<html><body>HSCodeHub YouTube</body></html>';

Blob pdfBlob=Blob.toPdf(hsCodeHubHtml); // generated using Blob.toPdf()
ContentVersion pdfFile=new ContentVersion();
pdfFile.Title='@HSCodeHub.pdf';
pdfFile.PathOnClient='@HSCodeHub.pdf';
pdfFile.VersionData=pdfBlob;
pdfFile.IsMajorVersion=true;
pdfFile.FirstPublishLocationId=acc.Id;
insert pdfFile;
