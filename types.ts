export type HubItem={id:string;user_id:string;area:string;kind:string;title:string;content:Record<string,any>;created_at:string;updated_at:string};
export const subjects=['Accounting','Business Laws','Quantitative Aptitude','Business Economics'];
export const navGroups=[{label:'Workspace',items:[['Overview','LayoutDashboard'],['My Tasks','CheckSquare'],['Quick Notes','StickyNote'],['Calendar','CalendarDays'],['File Manager','FolderOpen']]},{label:'Dedicated spaces',items:[['CA Space','GraduationCap'],['Film Studio','Clapperboard']]}] as const;
