public class AccountPdfGenerator {
    
    public static void generateAccountPdf(Id accountId) {
        
        Account acc = [SELECT Id, Name, Industry, Phone, Website FROM Account WHERE Id = :accountId LIMIT 1];
        
        String htmlContent =
            '<html>' +
            '<body style="font-family:Arial; font-size:12px;">' +
            
            '<h1 style="color:#1F497D;">Account Summary</h1>' +
            
            '<table style="width:100%; border-collapse:collapse;">' +
            
            '<tr>' +
            '<td style="font-weight:bold; background-color:#f2f2f2; padding:8px; border:1px solid #ddd;">Account Name</td>' +
            '<td style="padding:8px; border:1px solid #ddd;">' + String.valueOf(acc.Name) + '</td>' +
            '</tr>' +
            
            '<tr>' +
            '<td style="font-weight:bold; background-color:#f2f2f2; padding:8px; border:1px solid #ddd;">Industry</td>' +
            '<td style="padding:8px; border:1px solid #ddd;">' + String.valueOf(acc.Industry) + '</td>' +
            '</tr>' +
            
            '<tr>' +
            '<td style="font-weight:bold; background-color:#f2f2f2; padding:8px; border:1px solid #ddd;">Phone</td>' +
            '<td style="padding:8px; border:1px solid #ddd;">' + String.valueOf(acc.Phone) + '</td>' +
            '</tr>' +
            
            '<tr>' +
            '<td style="font-weight:bold; background-color:#f2f2f2; padding:8px; border:1px solid #ddd;">Website</td>' +
            '<td style="padding:8px; border:1px solid #ddd;">' + String.valueOf(acc.Website) + '</td>' +
            '</tr>' +
            
            '</table>' +
            '</body>' +
            '</html>';
              
        //Convert HTML to PDF
        Blob pdfBlob = Blob.toPdf(htmlContent);
        
        //Create File (ContentVersion)
        ContentVersion cv = new ContentVersion();
        cv.Title = 'Account_Summary_' + acc.Name;
        cv.PathOnClient = 'Account_Summary_' + acc.Name + '.pdf';
        cv.VersionData = pdfBlob;
        
        insert cv;
        
        //Link File to Account
        ContentDocumentLink cdl = new ContentDocumentLink();
        cdl.ContentDocumentId = [SELECT ContentDocumentId FROM ContentVersion WHERE Id = :cv.Id].ContentDocumentId;       
        cdl.LinkedEntityId = acc.Id;
        cdl.ShareType = 'V'; // Viewer access
        cdl.Visibility = 'AllUsers';
        
        insert cdl;
    }
}