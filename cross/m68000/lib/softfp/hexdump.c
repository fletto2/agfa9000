main(){
  int f,n,i; unsigned char b[1024];
  f=open("/usr/lib/libgcc.a",0);
  for(;;){ n=read(f,b,1024); if(n<=0) break; for(i=0;i<n;i++) printf("%02x",b[i]); }
  printf("\n");
}
