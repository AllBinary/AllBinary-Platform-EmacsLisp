;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2011 AllBinary
;;;; 
;;;; By agreeing to this license you and any business entity you represent are
;;;; legally bound to the AllBinary Open License Version 1 legal agreement.
;;;; 
;;;; You may obtain the AllBinary Open License Version 1 legal agreement from
;;;; AllBinary or the root directory of AllBinary's AllBinary Platform repository.
;;;; 
;;;; Created By: Travis Berthelot
;;;;  
;;;; Generated Code Do Not Modify
;;;; package org.allbinary.input.automation

(defclass InputAutomationJFrame (JFrame)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_inputAutomationModuleConfigurations :initform nil)
   (f_inputAutomationModuleFactory :initform nil)
   (f_inputAutomationModuleInterface :initform nil)
   (f_runnableInterface :initform nil)
   (f_thread :initform nil)
   (f_helpSet :initform nil)
   (f_uri :initform nil)
   (f_aboutJMenuItem :initform nil)
   (f_automationModuleConfigurationJPanel :initform nil)
   (f_gameRobotJTabbedPane :initform nil)
   (f_helpJMenuItem :initform nil)
   (f_inputAutomationModuleJList :initform nil)
   (f_inputAutomationModuleJPanel :initform nil)
   (f_jScrollPane1 :initform nil)
   (f_mainJMenuBar :initform nil)
   (f_modulesJMenuItem :initform nil)
   (f_noModuleSelectedJDialog :initform nil)
   (f_noModuleSelectedJLabel :initform nil)
   (f_optionsJMenu :initform nil)
   (f_processingJMenu :initform nil)
   (f_startJMenuItem :initform nil)
   (f_stopJMenuItem :initform nil)
   (f_stopOnFocusJCheckBoxMenuItem :initform nil)
   (f_subscriptionJMenuItem :initform nil)
   (f_toolsJMenu :initform nil)
   (f_updatesJMenuItem :initform nil)))

(JR.registerInterfaces (quote InputAutomationJFrame) (quote (InputAutomationConfigurationModuleChangeListener InputAutomationRobotChangeListener HelpSetListener )))

(defvar InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME :jnone)
(defun InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME ()
  (when (eq InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME :jnone) (setq InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME nil) (setq InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME nil))
  InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME)
(defun InputAutomationJFrame.jset_INPUTAUTOMATION_JFRAME (value) (setq InputAutomationJFrame.jcell_INPUTAUTOMATION_JFRAME value))
(gv-define-simple-setter InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME InputAutomationJFrame.jset_INPUTAUTOMATION_JFRAME)

    
(defun InputAutomationJFrame.jnew_0 ()
  (let ((this (make-instance 'InputAutomationJFrame)))
    (InputAutomationJFrame.jinit_0 this)
    this))

(defun InputAutomationJFrame.jinit_0 (this)
  (JR.superInit "JFrame" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_inputAutomationModuleConfigurations) (InputAutomationModuleConfigurations.jnew_0))
    
    
    
    
    
    (setf (slot-value this 'f_uri) (URI.jnew_1 "http://geocities.com/allbinary/"))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_url l_imageIcon)
    (cl-block jreturn
        (jm_initComponents_0 this)
        (setf l_url (jm_getResource_1 (JR.className this) "/help/Help.hs"))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "URL: " (JR.str l_url)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf (JR.lexicalField this 'f_helpSet) (jm_getHelpSet_1 (JavaHelpUtil.jm_getInstance_0) l_url))
        (setf l_url (jm_getResource_1 (JR.className this) "/resources/allbinaryicon8bit.jpg"))
        (setf l_imageIcon (ImageIcon.jnew_1 l_url))
        (jm_setIconImage_1 this (jm_getImage_0 l_imageIcon))
        (jm_init_0 this)))
  this)

    
(unless (fboundp 'jm_helpSetAdded_1) (cl-defgeneric jm_helpSetAdded_1 (this p1)))
(cl-defmethod jm_helpSetAdded_1 ((this InputAutomationJFrame) l_helpSetEvent)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_helpSet) (jm_getHelpSet_0 l_helpSetEvent)))))

    
(unless (fboundp 'jm_helpSetRemoved_1) (cl-defgeneric jm_helpSetRemoved_1 (this p1)))
(cl-defmethod jm_helpSetRemoved_1 ((this InputAutomationJFrame) l_helpSetEvent)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_helpSet) (jm_getHelpSet_0 l_helpSetEvent)))))

    
(unless (fboundp 'jm_init_0) (cl-defgeneric jm_init_0 (this)))
(cl-defmethod jm_init_0 ((this InputAutomationJFrame))
  (let (l_inputAutomationConfigurationFactory l_inputAutomationModuleConfigurationList)
    (cl-block jreturn
        (setf l_inputAutomationConfigurationFactory (InputAutomationConfigurationFactory.jm_getInstance_0))
        (jm_init_1 l_inputAutomationConfigurationFactory (InputAutomationClientInformationFactory.jm_getInstance_0))
        (setf l_inputAutomationModuleConfigurationList (jm_getInputAutomationModuleConfigurationList_0 (slot-value l_inputAutomationConfigurationFactory 'f_inputAutomationConfiguration)))
        (if (null l_inputAutomationModuleConfigurationList)
            (progn
            nil)
            (progn
            (setf (JR.lexicalField this 'f_inputAutomationModuleConfigurations) (InputAutomationModuleConfigurations.jnew_1 l_inputAutomationModuleConfigurationList))))
        (setf (JR.lexicalField this 'f_inputAutomationModuleFactory) (InputAutomationModuleFactoryFactory.jnew_2 (JR.lexicalField this 'f_inputAutomationModuleConfigurations) this))
        (jm_execute_0 (JListSwingWorker.jnew_2 (JR.lexicalField this 'f_inputAutomationModuleJList) (jm_getListModel_0 (JR.lexicalField this 'f_inputAutomationModuleFactory))))
        (jm_setEnabledAt_2 (JR.lexicalField this 'f_gameRobotJTabbedPane) 1 nil)
        (jm_setSelectedIndex_1 (JR.lexicalField this 'f_gameRobotJTabbedPane) 0))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this InputAutomationJFrame))
  (let (l_noModuleSelectedJDialogLayout l_inputAutomationModuleJPanelLayout l_automationModuleConfigurationJPanelLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_noModuleSelectedJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_noModuleSelectedJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_gameRobotJTabbedPane) (JTabbedPane.jnew_0))
        (setf (JR.lexicalField this 'f_inputAutomationModuleJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_jScrollPane1) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_inputAutomationModuleJList) (JList.jnew_0))
        (setf (JR.lexicalField this 'f_automationModuleConfigurationJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_mainJMenuBar) (JMenuBar.jnew_0))
        (setf (JR.lexicalField this 'f_processingJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_startJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_stopJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_optionsJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_stopOnFocusJCheckBoxMenuItem) (JCheckBoxMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_toolsJMenu) (JMenu.jnew_0))
        (setf (JR.lexicalField this 'f_helpJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_updatesJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_subscriptionJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_modulesJMenuItem) (JMenuItem.jnew_0))
        (setf (JR.lexicalField this 'f_aboutJMenuItem) (JMenuItem.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_noModuleSelectedJDialog) (Dimension.jnew_2 200 100))
        (jm_setText_1 (JR.lexicalField this 'f_noModuleSelectedJLabel) "Please Select A Module")
        (setf l_noModuleSelectedJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_noModuleSelectedJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_noModuleSelectedJDialog)) l_noModuleSelectedJDialogLayout)
        (jm_setHorizontalGroup_1 l_noModuleSelectedJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_noModuleSelectedJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_noModuleSelectedJDialogLayout)) (JR.lexicalField this 'f_noModuleSelectedJLabel)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_noModuleSelectedJDialogLayout (jm_addComponent_5 (jm_createParallelGroup_1 l_noModuleSelectedJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_noModuleSelectedJLabel) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 48 (Short.jstatic_MAX_VALUE)))
        (jm_setDefaultCloseOperation_1 this (WindowConstants.jstatic_EXIT_ON_CLOSE))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 325 215))
        (jm_setResizable_1 this nil)
        (jm_addWindowFocusListener_1 this (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_formWindowGainedFocus_1 this l_evt)))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_formWindowLostFocus_1 this l_evt)))))) (JR.superInit "WindowFocusListener" 0 janon ) janon))
        (jm_addFocusListener_1 this (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_formFocusGained_1 this l_evt)))) (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_formFocusLost_1 this l_evt)))))) (JR.superInit "FocusAdapter" 0 janon ) janon))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_gameRobotJTabbedPane) (Dimension.jnew_2 320 200))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_inputAutomationModuleJList) (Dimension.jnew_2 200 0))
        (jm_addListSelectionListener_1 (JR.lexicalField this 'f_inputAutomationModuleJList) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_inputAutomationModuleJListValueChanged_1 this l_evt)))))) (JR.superInit "ListSelectionListener" 0 janon ) janon))
        (jm_setViewportView_1 (JR.lexicalField this 'f_jScrollPane1) (JR.lexicalField this 'f_inputAutomationModuleJList))
        (setf l_inputAutomationModuleJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_inputAutomationModuleJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_inputAutomationModuleJPanel) l_inputAutomationModuleJPanelLayout)
        (jm_setHorizontalGroup_1 l_inputAutomationModuleJPanelLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_inputAutomationModuleJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_4 (jm_createSequentialGroup_0 l_inputAutomationModuleJPanelLayout) (JR.lexicalField this 'f_jScrollPane1) (GroupLayout.jstatic_PREFERRED_SIZE) 199 (GroupLayout.jstatic_PREFERRED_SIZE)) 367 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_inputAutomationModuleJPanelLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_inputAutomationModuleJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_4 (jm_createSequentialGroup_0 l_inputAutomationModuleJPanelLayout) (JR.lexicalField this 'f_jScrollPane1) (GroupLayout.jstatic_PREFERRED_SIZE) 330 (GroupLayout.jstatic_PREFERRED_SIZE)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (jm_addTab_2 (JR.lexicalField this 'f_gameRobotJTabbedPane) "Modules" (JR.lexicalField this 'f_inputAutomationModuleJPanel))
        (setf l_automationModuleConfigurationJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_automationModuleConfigurationJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_automationModuleConfigurationJPanel) l_automationModuleConfigurationJPanelLayout)
        (jm_setHorizontalGroup_1 l_automationModuleConfigurationJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_automationModuleConfigurationJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 566 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_automationModuleConfigurationJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_automationModuleConfigurationJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 334 (Short.jstatic_MAX_VALUE)))
        (jm_addTab_2 (JR.lexicalField this 'f_gameRobotJTabbedPane) "Configuration" (JR.lexicalField this 'f_automationModuleConfigurationJPanel))
        (jm_setText_1 (JR.lexicalField this 'f_processingJMenu) "Processing")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_processingJMenu) "Set module processing state")
        (jm_setText_1 (JR.lexicalField this 'f_startJMenuItem) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START))
        (jm_addActionListener_1 (JR.lexicalField this 'f_startJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_startJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_startJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_stopJMenuItem) "Stop")
        (jm_addActionListener_1 (JR.lexicalField this 'f_stopJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_stopJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_processingJMenu) (JR.lexicalField this 'f_stopJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_mainJMenuBar) (JR.lexicalField this 'f_processingJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_optionsJMenu) "Options")
        (jm_addActionListener_1 (JR.lexicalField this 'f_optionsJMenu) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_optionsJMenuActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setSelected_1 (JR.lexicalField this 'f_stopOnFocusJCheckBoxMenuItem) t)
        (jm_setEnabled_1 (JR.lexicalField this 'f_stopOnFocusJCheckBoxMenuItem) nil)
        (jm_setLabel_1 (JR.lexicalField this 'f_stopOnFocusJCheckBoxMenuItem) "Stop Module On Focus")
        (jm_addActionListener_1 (JR.lexicalField this 'f_stopOnFocusJCheckBoxMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_optionsJMenu) (JR.lexicalField this 'f_stopOnFocusJCheckBoxMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_mainJMenuBar) (JR.lexicalField this 'f_optionsJMenu))
        (jm_setText_1 (JR.lexicalField this 'f_toolsJMenu) "Help")
        (jm_setText_1 (JR.lexicalField this 'f_helpJMenuItem) "Help")
        (jm_addActionListener_1 (JR.lexicalField this 'f_helpJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_helpJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_toolsJMenu) (JR.lexicalField this 'f_helpJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_updatesJMenuItem) "Updates")
        (jm_addActionListener_1 (JR.lexicalField this 'f_updatesJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_9))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_updatesJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_toolsJMenu) (JR.lexicalField this 'f_updatesJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_subscriptionJMenuItem) "Subscription")
        (jm_addActionListener_1 (JR.lexicalField this 'f_subscriptionJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_10))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_subscriptionJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_toolsJMenu) (JR.lexicalField this 'f_subscriptionJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_modulesJMenuItem) "Module Manager")
        (jm_addActionListener_1 (JR.lexicalField this 'f_modulesJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_11))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_modulesJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_toolsJMenu) (JR.lexicalField this 'f_modulesJMenuItem))
        (jm_setText_1 (JR.lexicalField this 'f_aboutJMenuItem) "About")
        (jm_addActionListener_1 (JR.lexicalField this 'f_aboutJMenuItem) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_12))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_aboutJMenuItemActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_toolsJMenu) (JR.lexicalField this 'f_aboutJMenuItem))
        (jm_add_1 (JR.lexicalField this 'f_mainJMenuBar) (JR.lexicalField this 'f_toolsJMenu))
        (jm_setJMenuBar_1 this (JR.lexicalField this 'f_mainJMenuBar))
        (setf l_layout (GroupLayout.jnew_1 (jm_getContentPane_0 this)))
        (jm_setLayout_1 (jm_getContentPane_0 this) l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addComponent_5 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_gameRobotJTabbedPane) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 571 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_layout (jm_addComponent_5 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_gameRobotJTabbedPane) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 359 (Short.jstatic_MAX_VALUE)))
        (jm_pack_0 this))))

    
(unless (fboundp 'jm_subscriptionJMenuItemActionPerformed_1) (cl-defgeneric jm_subscriptionJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_subscriptionJMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_browse_1 (Desktop.jm_getDesktop_0) (JR.lexicalField this 'f_uri))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "subscriptionJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updatesJMenuItemActionPerformed_1) (cl-defgeneric jm_updatesJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_updatesJMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_browse_1 (Desktop.jm_getDesktop_0) (JR.lexicalField this 'f_uri))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "updatesJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_aboutJMenuItemActionPerformed_1) (cl-defgeneric jm_aboutJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_aboutJMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let (l_textJDialog)
    (cl-block jreturn
        (setf l_textJDialog (BasicTextJDialog.jnew_1 "Copyright (c) 2002-2007 AllBinary"))
        (jm_setVisible_1 l_textJDialog t)
        (jm_setLocationRelativeTo_1 l_textJDialog this))))

    
(unless (fboundp 'jm_modulesJMenuItemActionPerformed_1) (cl-defgeneric jm_modulesJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_modulesJMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_start_0 (DesktopBundle.jnew_0))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "modulesJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_helpJMenuItemActionPerformed_1) (cl-defgeneric jm_helpJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_helpJMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_show_1 (JavaHelpUtil.jm_getInstance_0) (JR.lexicalField this 'f_helpSet)))))

    
(unless (fboundp 'jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1) (cl-defgeneric jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_stopOnFocusJCheckBoxMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_optionsJMenuActionPerformed_1) (cl-defgeneric jm_optionsJMenuActionPerformed_1 (this p1)))
(cl-defmethod jm_optionsJMenuActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_formWindowLostFocus_1) (cl-defgeneric jm_formWindowLostFocus_1 (this p1)))
(cl-defmethod jm_formWindowLostFocus_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Nothing" this "focusLost"))))

    
(unless (fboundp 'jm_formWindowGainedFocus_1) (cl-defgeneric jm_formWindowGainedFocus_1 (this p1)))
(cl-defmethod jm_formWindowGainedFocus_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (if (jm_isSelected_0 (JR.lexicalField this 'f_stopOnFocusJCheckBoxMenuItem))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Stopping" this "focusGained")
            (if (not (null (JR.lexicalField this 'f_runnableInterface)))
                (progn
                (jm_setRunning_1 (JR.lexicalField this 'f_runnableInterface) nil))))))))

    
(unless (fboundp 'jm_formFocusLost_1) (cl-defgeneric jm_formFocusLost_1 (this p1)))
(cl-defmethod jm_formFocusLost_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_formFocusGained_1) (cl-defgeneric jm_formFocusGained_1 (this p1)))
(cl-defmethod jm_formFocusGained_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_inputAutomationModuleJListValueChanged_1) (cl-defgeneric jm_inputAutomationModuleJListValueChanged_1 (this p1)))
(cl-defmethod jm_inputAutomationModuleJListValueChanged_1 ((this InputAutomationJFrame) l_evt)
  (let (l_gameAutomationRobotModuleNameString l_layout)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_gameAutomationRobotModuleNameString (jm_getSelectedValue_0 (JR.lexicalField this 'f_inputAutomationModuleJList)))
            (if (not (null l_gameAutomationRobotModuleNameString))
                (progn
                (setf (JR.lexicalField this 'f_inputAutomationModuleInterface) (jm_getInstance_1 (JR.lexicalField this 'f_inputAutomationModuleFactory) l_gameAutomationRobotModuleNameString))
                (jm_removeAll_0 (jm_getAutomationModuleConfigurationJPanel_0 this))
                (setf l_layout (jm_getLayout_0 (jm_getAutomationModuleConfigurationJPanel_0 this)))
                (jm_setHorizontalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 395 (Short.jstatic_MAX_VALUE)) (jm_getConfigurationJPanel_0 (JR.lexicalField this 'f_inputAutomationModuleInterface)) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
                (jm_setVerticalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 256 (Short.jstatic_MAX_VALUE)) (jm_getConfigurationJPanel_0 (JR.lexicalField this 'f_inputAutomationModuleInterface)) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
                (jm_setEnabledAt_2 (JR.lexicalField this 'f_gameRobotJTabbedPane) 1 t)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat "Setting Module: " l_gameAutomationRobotModuleNameString) " and Configuration JPanel") this "gameAutomationRobotModuleJListValueChanged"))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Module name was null" this "gameAutomationRobotModuleJListValueChanged")
                (jm_setEnabledAt_2 (JR.lexicalField this 'f_gameRobotJTabbedPane) 1 nil)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "gameAutomationRobotModuleJListValueChanged" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_stopJMenuItemActionPerformed_1) (cl-defgeneric jm_stopJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_stopJMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (if (not (null (JR.lexicalField this 'f_runnableInterface)))
            (progn
            (jm_setRunning_1 (JR.lexicalField this 'f_runnableInterface) nil))
            (progn
            (jm_setVisible_1 (JR.lexicalField this 'f_noModuleSelectedJDialog) t)
            (jm_setLocationRelativeTo_1 (JR.lexicalField this 'f_noModuleSelectedJDialog) this))))))

    
(unless (fboundp 'jm_startJMenuItemActionPerformed_1) (cl-defgeneric jm_startJMenuItemActionPerformed_1 (this p1)))
(cl-defmethod jm_startJMenuItemActionPerformed_1 ((this InputAutomationJFrame) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Starting" this "startJMenuItemActionPerformed")
            (if (not (null (JR.lexicalField this 'f_inputAutomationModuleInterface)))
                (progn
                (setf (JR.lexicalField this 'f_runnableInterface) (jm_getInstance_0 (JR.lexicalField this 'f_inputAutomationModuleInterface)))
                (if (not (null (JR.lexicalField this 'f_runnableInterface)))
                    (progn
                    (setf (JR.lexicalField this 'f_thread) (Thread.jnew_1 (JR.lexicalField this 'f_runnableInterface)))
                    (jm_setPriority_1 (JR.lexicalField this 'f_thread) (JR.i32 (+ (Thread.jstatic_MIN_PRIORITY) 1)))
                    (jm_start_0 (JR.lexicalField this 'f_thread)))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Runnnable was null" this "startJMenuItemActionPerformed")
                    (jm_setVisible_1 (JR.lexicalField this 'f_noModuleSelectedJDialog) t)
                    (jm_setLocationRelativeTo_1 (JR.lexicalField this 'f_noModuleSelectedJDialog) this))))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "InputAutomationModuleInterface was null" this "startJMenuItemActionPerformed")
                (jm_setVisible_1 (JR.lexicalField this 'f_noModuleSelectedJDialog) t)
                (jm_setLocationRelativeTo_1 (JR.lexicalField this 'f_noModuleSelectedJDialog) this)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "startJMenuItemActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun InputAutomationJFrame.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME)))))

    
(defun InputAutomationJFrame.jm_destroy_0 ()
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME) nil))))

    
(defun InputAutomationJFrame.jm_create_1 (l_inputAutomationBundleActivatorListenerInterface)
  (let (l_appUrlGlobals l_logUtil l_commonStrings)
    (cl-block jreturn
        (LogConfigTypeFactory.jm_getInstance_0)
        (setf l_appUrlGlobals (AppUrlGlobals.jnew_0))
        (jm_setWebappPath_1 l_appUrlGlobals "G:/mnt/bc/mydev/work_automation/automation/run/")
        (URLGLOBALS.jm_init_1 l_appUrlGlobals)
        (WebappClassLoaderInfo.jm_setLoader_1 (jm_getClassLoader_0 (JR.className l_appUrlGlobals)))
        (EventQueue.jm_invokeLater_1 (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_13))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (let ((this janonSelf))
  (let (l_logUtil l_commonStrings)
    (cl-block jreturn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (condition-case jcaught (progn
                    (jm_putF_3 l_logUtil "Running" this (slot-value l_commonStrings 'f_RUN))
                    (setf (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME) (InputAutomationJFrame.jnew_0))
                    (jm_addListener_1 (InputRobotFactory.jm_getInstance_0) (InputAutomationJFrame.jm_getInstance_0))
                    (if (not (null l_inputAutomationBundleActivatorListenerInterface))
                        (progn
                        (jm_registerAsService_0 l_inputAutomationBundleActivatorListenerInterface)
                        (jm_useServices_0 l_inputAutomationBundleActivatorListenerInterface)))
                    (jm_setVisible_1 (InputAutomationJFrame.jstatic_INPUTAUTOMATION_JFRAME) t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                    (jm_put_4 l_logUtil (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(defun InputAutomationJFrame.jm_main_1 (l_args)
  (let ()
    (cl-block jreturn
        (InputAutomationJFrame.jm_create_1 nil))))

    
(unless (fboundp 'jm_getAutomationModuleConfigurationJPanel_0) (cl-defgeneric jm_getAutomationModuleConfigurationJPanel_0 (this)))
(cl-defmethod jm_getAutomationModuleConfigurationJPanel_0 ((this InputAutomationJFrame))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_automationModuleConfigurationJPanel)))))

    
(unless (fboundp 'jm_setAutomationModuleConfigurationJPanel_1) (cl-defgeneric jm_setAutomationModuleConfigurationJPanel_1 (this p1)))
(cl-defmethod jm_setAutomationModuleConfigurationJPanel_1 ((this InputAutomationJFrame) l_automationModuleConfigurationJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_automationModuleConfigurationJPanel) l_automationModuleConfigurationJPanel))))

    
(JR.defmethod jm_onAdd_1 ((this InputAutomationJFrame) l_inputAutomationRobotChangeEvent)
  (JR.overload (list
    (list (lambda ( l_inputAutomationRobotChangeEvent) 
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "onAdd")
            (jm_add_1 (InputRobotFactory.jm_getInstance_0) (jm_getInputRobotInterface_0 (jm_getInputAutomationRobotInterfaceWrapper_0 l_inputAutomationRobotChangeEvent)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onAdd" l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:InputAutomationRobotChangeEvent"))
    (list (lambda ( l_inputAutomationConfigurationChangeEvent) 
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "onAdd")
            (jm_add_1 (JR.lexicalField this 'f_inputAutomationModuleConfigurations) (jm_getInputAutomationModuleConfiguration_0 l_inputAutomationConfigurationChangeEvent))
            (jm_init_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onAdd" l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:InputAutomationConfigurationModuleChangeEvent"))) l_inputAutomationRobotChangeEvent))

    
(JR.defmethod jm_onRemove_1 ((this InputAutomationJFrame) l_inputAutomationRobotChangeEvent)
  (JR.overload (list
    (list (lambda ( l_inputAutomationRobotChangeEvent) 
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "onRemove")
            (jm_add_1 (InputRobotFactory.jm_getInstance_0) (jm_getInputRobotInterface_0 (jm_getInputAutomationRobotInterfaceWrapper_0 l_inputAutomationRobotChangeEvent)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onRemove" l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:InputAutomationRobotChangeEvent"))
    (list (lambda ( l_inputAutomationConfigurationChangeEvent) 
  (let (l_inputAutomationConfiguration l_inputAutomationModuleConfigurationList l_logUtil l_commonStrings l_inputAutomationModuleConfigurations)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "onRemove")
            (setf l_inputAutomationConfiguration (slot-value (InputAutomationConfigurationFactory.jm_getInstance_0) 'f_inputAutomationConfiguration))
            (setf l_inputAutomationModuleConfigurationList (jm_getInputAutomationModuleConfigurationList_0 l_inputAutomationConfiguration))
            (if (null l_inputAutomationModuleConfigurationList)
                (progn
                (setf l_logUtil (LogUtil.jm_getInstance_0))
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_putF_3 l_logUtil (JR.concat "inputAutomationModuleConfigurationList: " (JR.str l_inputAutomationModuleConfigurationList)) this (slot-value l_commonStrings 'f_INIT))
                (JR.throw (JR.newException "Exception"))))
            (setf l_inputAutomationModuleConfigurations (InputAutomationModuleConfigurations.jnew_1 (jm_getInputAutomationModuleConfigurationList_0 l_inputAutomationConfiguration)))
            (jm_remove_1 l_inputAutomationModuleConfigurations (jm_getInputAutomationModuleConfiguration_0 l_inputAutomationConfigurationChangeEvent))
            (jm_init_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "onRemove" l_e))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "L:InputAutomationConfigurationModuleChangeEvent"))) l_inputAutomationRobotChangeEvent))

    
    (JR.inheritStatics "InputAutomationJFrame" "JFrame")
(JR.inheritStatics "InputAutomationJFrame" "InputAutomationConfigurationModuleChangeListener")
(JR.inheritStatics "InputAutomationJFrame" "InputAutomationRobotChangeListener")
(JR.inheritStatics "InputAutomationJFrame" "HelpSetListener")


(JR.classPackage "InputAutomationJFrame" "org.allbinary.input.automation")

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_1 (WindowFocusListener) ((jcallbacks :initform [])))
(JR.defmethod jm_windowGainedFocus_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(JR.defmethod jm_windowLostFocus_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 1) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_2 (FocusAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_focusGained_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(JR.defmethod jm_focusLost_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 1) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_3 (ListSelectionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_valueChanged_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_6 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_7 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_8 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_9 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_9) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_10 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_10) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_11 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_11) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_12 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_12) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_13 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_input_automation_InputAutomationJFrame_13)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

