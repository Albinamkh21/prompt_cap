namespace ai.prompts;

using {  cuid, managed } from '@sap/cds/common';


entity Prompts : cuid, managed {
  title     : String(255);
  content   : LargeString;
  metadata  : LargeString;       
  isActive  : Boolean default false;

  model     : Association to Models; 
  comments  : Composition of many Comments on comments.prompt = $self;
  likes     : Composition of many Likes    on likes.prompt    = $self;
}

entity Comments : cuid, managed {
  prompt   : Association to Prompts not null;  
  author   : Integer not null;                   
  text     : LargeString;                  

  replyTo  : Association to Comments;        
}

entity Likes : cuid, managed {
  prompt   : Association to Prompts not null;  
  author   : Integer not null;            
  value    : Integer enum {
    Like     = 1;
    Dislike =  0;

  } default 0;

}

entity Models :  cuid, managed {
  title  : String(50);
}