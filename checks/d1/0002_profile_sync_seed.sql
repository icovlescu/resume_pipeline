INSERT OR REPLACE INTO profile_surfaces VALUES ('github','GitHub profile and repositories','https://github.com/icovlescu','live');
INSERT OR REPLACE INTO profile_surfaces VALUES ('cloudflare','covlescu.com on Cloudflare','https://dash.cloudflare.com','live');
INSERT OR REPLACE INTO profile_surfaces VALUES ('site','covlescu.com and the public CV','https://covlescu.com','live');
INSERT OR REPLACE INTO profile_surfaces VALUES ('projects','Linked projects (Rosetta Stone, Daily Food Advisor, parking guide, Skill Gap Bridger)',NULL,'live');
INSERT OR REPLACE INTO profile_surfaces VALUES ('linkedin','LinkedIn','https://www.linkedin.com/in/iulian-covlescu-92917618','manual');
INSERT OR REPLACE INTO profile_surfaces VALUES ('decisions','Profile facts to decide',NULL,'mixed');
INSERT OR REPLACE INTO profile_surfaces VALUES ('other','Other',NULL,'mixed');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('G1','github','Make 6 repositories public','iulian','0',NULL,'check G1 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('G2','github','Make 5 repositories private','iulian','0',NULL,'check G2 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('G3','github','Delete 4 job-application forks','iulian','0',NULL,'check G3 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('G4','github','Fill in GitHub public profile (name, bio, URL, location, photo)','iulian','0',NULL,'check G4 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('G5','github','Pin 6 repositories','iulian','0','G1','check G5 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('G6','github','Paste About texts on 7 repositories','iulian','0','G1','check G6 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('W1','cloudflare','Make www.covlescu.com redirect to covlescu.com','iulian','1',NULL,'check W1 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('W2','cloudflare','Turn off Bot Fight Mode','decision','1',NULL,'S1, S3, C1-C3 read pages instead of 403');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('W3','cloudflare','Stop failing Daily Food Advisor preview builds','iulian','1',NULL,'no red Workers Builds check on new PRs');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('S1','site','covlescu.com pages live with current positioning','claude','1',NULL,'check S1 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('S2','site','Public CV: 2 pages, no phone or email, current wording','claude','1',NULL,'check S2 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('S3','projects','Rosetta Stone never says audited','claude','1',NULL,'check S3 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('S4','projects','Daily Food Advisor live and indexable','claude','1',NULL,'check S4 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('S5','projects','Parking guide live','claude','1',NULL,'check S5 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('S6','projects','Skill Gap Bridger live','claude','1',NULL,'check S6 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('C1','decisions','Same BSc title on site and CV','decision','1','D3','check C1 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('C2','decisions','Same Dutch level on site and CV','decision','1','D4','check C2 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('C3','decisions','Same LinkedIn URL everywhere','decision','1','L2','check C3 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('L1','linkedin','Update LinkedIn headline, About, Independent AI Builder, Featured','iulian','0',NULL,'Iulian confirms');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('L2','linkedin','Claim a short LinkedIn custom URL','iulian','0',NULL,'Iulian sends the URL; C3 green after sync');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('D1','decisions','Email on the CV','decision','0',NULL,'Iulian answers');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('D2','decisions','Name form','decision','0',NULL,'Iulian answers');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('D3','decisions','Bachelor''s title as on the diploma','decision','0',NULL,'Iulian answers');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('D4','decisions','Dutch level','decision','0',NULL,'Iulian answers');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('D5','decisions','Booking.com Team Lead / Manager dates','decision','0',NULL,'Iulian answers');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('X1','other','Old Lovable Supabase project deleted','iulian','0',NULL,'check X1 green');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('M1','linkedin','LinkedIn top of profile confirmed','iulian','0','L1','Iulian confirms');
INSERT OR IGNORE INTO profile_items (id,surface_id,title,owner,claude_can_do,depends_on,done_when) VALUES ('M2','other','Native Dutch review of Skill Gap Bridger FDE content','iulian','0',NULL,'Iulian sends corrections or OK');
INSERT OR IGNORE INTO profile_checks (item_id,title,type,spec_json) VALUES
('G1','Profile README repo is public','repo_public','{"repo":"icovlescu"}'),
('G1','Rosetta Stone repo is public','repo_public','{"repo":"mcp_server_rosetta_stone"}'),
('G1','Amsterdam Parking Guide repo is public','repo_public','{"repo":"amsterdam-parking-guide"}'),
('G1','Daily Food Advisor public edition is public','repo_public','{"repo":"daily-food-advisor"}'),
('G1','Skill Gap Bridger repo is public','repo_public','{"repo":"skill-gap-bridger"}'),
('G1','covlescu.com source is public','repo_public','{"repo":"personal_page"}'),
('G1','my_new_place stays public (skills graph code)','repo_public','{"repo":"my_new_place"}'),
('G1','GoodSocials v2 fork stays public','repo_public','{"repo":"goodsocials"}'),
('G2','resume_pipeline is private','repo_hidden','{"repo":"resume_pipeline"}'),
('G2','Daily Food Advisor production repo stays private','repo_hidden','{"repo":"dailyfoodadvisor"}'),
('G2','docker is private or deleted','repo_hidden','{"repo":"docker"}'),
('G2','exploratory is private or deleted','repo_hidden','{"repo":"exploratory"}'),
('G2','next-starter-template is private or deleted','repo_hidden','{"repo":"next-starter-template"}'),
('G2','python_notebook is private or deleted','repo_hidden','{"repo":"python_notebook"}'),
('G2','amsterdam-parking-pal is private, or public and archived','repo_hidden_or_archived','{"repo":"amsterdam-parking-pal"}'),
('G3','career-ops fork deleted','repo_hidden','{"repo":"career-ops"}'),
('G3','JobSpy fork deleted','repo_hidden','{"repo":"JobSpy"}'),
('G3','Resume-Matcher fork deleted','repo_hidden','{"repo":"Resume-Matcher"}'),
('G3','ai-job-search fork deleted','repo_hidden','{"repo":"ai-job-search"}'),
('G4','GitHub name','gh_user','{"field":"name","equals":"Iulian Mihai Covlescu"}'),
('G4','GitHub bio','gh_user','{"field":"bio","contains":"Independent AI builder"}'),
('G4','GitHub website','gh_user','{"field":"blog","matches":"^(https?://)?covlescu\\.com/?$"}'),
('G4','GitHub location','gh_user','{"field":"location","contains":"Amsterdam"}'),
('G5','Pinned repositories','gh_pins','{"repos":["mcp_server_rosetta_stone","daily-food-advisor","amsterdam-parking-guide","skill-gap-bridger","my_new_place","goodsocials"]}'),
('G5','Profile README shows on github.com/icovlescu','url','{"url":"https://github.com/icovlescu","contains":["How it maps to forward deployed engineering"]}'),
('G6','About: Rosetta Stone','repo_about','{"repo":"mcp_server_rosetta_stone","description_contains":"MVP ledger for auditing","description_not":"price","homepage":"https://rosetta.covlescu.com"}'),
('G6','About: Amsterdam Parking Guide','repo_about','{"repo":"amsterdam-parking-guide","description_contains":"resident permit","homepage":"https://covlescu.com/amsterdam_parking"}'),
('G6','About: Daily Food Advisor','repo_about','{"repo":"daily-food-advisor","description_contains":"what do I eat","homepage":"https://dailyfoodadvisor.com"}'),
('G6','About: Skill Gap Bridger','repo_about','{"repo":"skill-gap-bridger","description_contains":"Dutch","homepage":"https://covlescu.com/project/skill_gap_bridger/"}'),
('G6','About: my_new_place','repo_about','{"repo":"my_new_place","description_contains":"Skills-evidence graph","homepage":"https://covlescu.com/personal-page/skills/"}'),
('G6','About: GoodSocials v2','repo_about','{"repo":"goodsocials","description_contains":"Pavel Kucherbaev"}'),
('G6','About: personal_page','repo_about','{"repo":"personal_page","description_contains":"covlescu.com","homepage":"https://covlescu.com"}'),
('W1','www.covlescu.com redirects to covlescu.com','redirect','{"url":"https://www.covlescu.com/","to":"https://covlescu.com/"}'),
('S1','Home page live with forward deployed framing','url','{"url":"https://covlescu.com/","contains":["How this maps to forward deployed engineering","Daily Food Advisor"]}'),
('S1','robots.txt','url','{"url":"https://covlescu.com/robots.txt","contains":["Sitemap"]}'),
('S1','llms.txt','url','{"url":"https://covlescu.com/llms.txt","contains":["forward deployed"],"not":["priced"]}'),
('S1','Skills page','url','{"url":"https://covlescu.com/personal-page/skills/","contains":["How my AI builder work maps"]}'),
('S2','Public CV: 2 pages, no phone or email, forward deployed line','pdf','{"url":"https://covlescu.com/personal-page/Iulian_Mihai_Covlescu_CV.pdf","pages":2,"contains":["forward deployed"],"not":["@","\\+31"]}'),
('S3','Rosetta Stone never says audited (only ''not an audit'')','url','{"url":"https://rosetta.covlescu.com/","not":["\\baudited\\b(?![^.]{0,40}\\bnot\\b)","An audited"]}'),
('S4','Daily Food Advisor live','url','{"url":"https://dailyfoodadvisor.com/"}'),
('S4','Daily Food Advisor can be indexed by search engines','url','{"url":"https://dailyfoodadvisor.com/","not":["noindex"]}'),
('S5','Parking guide live','url','{"url":"https://covlescu.com/amsterdam_parking/"}'),
('S6','Skill Gap Bridger live','url','{"url":"https://covlescu.com/project/skill_gap_bridger/"}'),
('C1','Same BSc title on site and CV','same','{"label":"BSc","regex":"BSc ([A-Za-z]+, [A-Za-z]+ and [A-Za-z ]+?),? Politehnica","sources":[{"url":"https://covlescu.com/","kind":"html"},{"url":"https://covlescu.com/personal-page/Iulian_Mihai_Covlescu_CV.pdf","kind":"pdf"}]}'),
('C2','Same Dutch level on site and CV','same','{"label":"Dutch","regex":"Dutch,? \\(?(?:currently )?([A-C][12](?:[–-][A-C][12])?)","sources":[{"url":"https://covlescu.com/","kind":"html"},{"url":"https://covlescu.com/personal-page/Iulian_Mihai_Covlescu_CV.pdf","kind":"pdf"}]}'),
('C3','LinkedIn link is the same everywhere','same','{"label":"LinkedIn","regex":"linkedin\\.com/in/([A-Za-z0-9-]+)","sources":[{"url":"https://covlescu.com/","kind":"html"},{"url":"https://covlescu.com/llms.txt","kind":"html"},{"url":"https://covlescu.com/personal-page/Iulian_Mihai_Covlescu_CV.pdf","kind":"pdf"},{"url":"https://raw.githubusercontent.com/icovlescu/icovlescu/HEAD/README.md","kind":"html"}]}'),
('X1','Old Lovable Supabase project deleted','url_gone','{"urls":["https://jbmdstcqwpehtebfnnox.supabase.co/rest/v1/"]}'),
('M1','LinkedIn top of profile updated (headline, About, Independent AI Builder)','manual','{}'),
('M2','Native Dutch review of the new Skill Gap Bridger sentences','manual','{}');
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('name','Iulian Mihai Covlescu','open','D2','CV, covlescu.com, GitHub (recommended)',NULL);
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('email_cv','covlescu_mihai@yahoo.com','open','D1','cv-system master/profile.yaml','recommended iulian@covlescu.com');
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('linkedin_url','linkedin.com/in/iulian-covlescu-92917618','open','L2','cv-system master/profile.yaml','short URL pending');
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('bsc_title',NULL,'open','D3',NULL,'CV: Electronics, Telecommunications and Information Technology; site: ... Information Science');
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('dutch_level','A2–B1, working towards B2','decided','D4','cv-system master/profile.yaml','consistent today');
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('headline_final','Applied AI and Data Science Leader | Machine Learning, Experimentation, Team Leadership','decided',NULL,'cv-system applications/FINAL_2026-12',NULL);
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('headline_fde','Applied AI Builder | Forward Deployed with the Business, from Data to Production','decided',NULL,'cv-system roles/forward_deployed.yaml','never claim the FDE title');
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('project_order','Rosetta Stone, Daily Food Advisor, Amsterdam Parking Guide','decided',NULL,'Iulian 11 Dec 2026',NULL);
INSERT OR IGNORE INTO profile_facts (key,value,status,item_id,source,note) VALUES ('website','https://covlescu.com','decided',NULL,NULL,NULL);
UPDATE profile_items SET status='verified', status_note='Supabase project no longer answers (11 Dec)' WHERE id='X1';
UPDATE profile_items SET status='verified' WHERE id='S2';
UPDATE profile_items SET status='verified' WHERE id='S4';
UPDATE profile_items SET status='verified' WHERE id='S5';
UPDATE profile_items SET status='verified' WHERE id='S6';
