import cds, { ApplicationService, Request } from '@sap/cds';

export default class PromptService extends ApplicationService {

  async init() {
    const { Prompts } = this.entities;


    this.on('activate', 'Prompts', async (req: Request) => {
      
      const { ID } = req.params[0];


      await cds.tx(req).run(
        UPDATE(Prompts).set({ isActive: false })
      );


      await cds.tx(req).run(
        UPDATE(Prompts).set({ isActive: true }).where({ ID })
      );


      return await cds.tx(req).run(
        SELECT.one.from(Prompts).where({ ID })
      );
    });

    return super.init();
  }

}
