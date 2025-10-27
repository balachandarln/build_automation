sid        = "c070b0a7-e56f-4350-a4bd-3c01811a284c"
cid        = "cd695650-01ad-45b5-b7c5-9e8ba108aed9"
tid        = "702c8df7-5670-48f3-babc-3053e78a82f9"
secret     = "hhu8Q~-QFoX7XSTRF0xag_9Pwug5XrkDZkEeubjv"
region     = "centralus"
rgname     = "bala-rg1"
vnetname   = "bala-vnetnew"
vnetaddr   = ["23.22.22.0/16"]
subnetname = ["vadapav-s11", "vadapav-s12", "vadapav-s13"]
subnetaddr = ["23.22.22.0/24", "23.22.22.64/24", "23.22.22.128/24"]
nicname    = "bala-nic1"
nsgname    = "bala-nsg1"
nsgrules1 = [{ "rulename" = "sshrule", "priority" = "100", "dport" = "22", "protocol" = "Tcp" },
  { "rulename" = "httprule", "priority" = "101", "dport" = "80", "protocol" = "Tcp" },
  { "rulename" = "httpsrule", "priority" = "102", "dport" = "443", "protocol" = "Tcp" },
  { "rulename" = "dbrule", "priority" = "103", "dport" = "3306", "protocol" = "Tcp" }
]

