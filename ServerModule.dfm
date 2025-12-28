object UniServerModule: TUniServerModule
  TempFolder = 'temp\'
  Title = 'PolyBank Web'
  SuppressErrors = []
  Bindings = <>
  CustomFiles.Strings = (
    'https://cdn.jsdelivr.net/npm/sweetalert2@11'
    
      'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.7.2/css/al' +
      'l.min.css')
  SSL.SSLOptions.RootCertFile = 'root.pem'
  SSL.SSLOptions.CertFile = 'cert.pem'
  SSL.SSLOptions.KeyFile = 'key.pem'
  SSL.SSLOptions.Method = sslvSSLv23
  SSL.SSLOptions.SSLVersions = [sslvTLSv1_1, sslvTLSv1_2]
  SSL.SSLOptions.Mode = sslmUnassigned
  SSL.SSLOptions.VerifyMode = []
  SSL.SSLOptions.VerifyDepth = 0
  ConnectionFailureRecovery.ErrorMessage = 'Connection Error'
  ConnectionFailureRecovery.RetryMessage = 'Retrying...'
  Height = 750
  Width = 1000
  PixelsPerInch = 120
end
