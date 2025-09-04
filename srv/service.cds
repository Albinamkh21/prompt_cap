using { ai.prompts as db } from '../db/schema';

service PromptService @(path:'/PromptService') {

  

  @cds.redirection.target
  entity Prompts  as projection on db.Prompts   
    {*
     } excluding {
        createdAt,
        createdBy,
        modifiedAt,
        modifiedBy
    } actions {
   
      action activate() returns Prompts; 
    
    };
    

  entity Comments as projection on db.Comments;
  entity Likes    as projection on db.Likes;
  entity Models    as projection on db.Models;


  @readonly
  entity ActivePrompt as projection on db.Prompts where isActive = true;

  


 
}