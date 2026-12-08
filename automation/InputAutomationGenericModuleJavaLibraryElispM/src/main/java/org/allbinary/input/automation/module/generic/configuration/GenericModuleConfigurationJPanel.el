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
;;;; package org.allbinary.input.automation.module.generic.configuration

(defclass GenericModuleConfigurationJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_stringUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_genericProfiles :initform nil)
   (f_selectedGenericProfile :initform nil)
   (f_blankGenericProfileActionsJPanel :initform nil)
   (f_buttonGroup2 :initform nil)
   (f_captureComparisonJCheckBox :initform nil)
   (f_captureMotionAnalysisJCheckBox :initform nil)
   (f_deleteProfileJButton :initform nil)
   (f_genericJTabbedPane :initform nil)
   (f_genericProfilesJList :initform nil)
   (f_genericProfilesJPanel :initform nil)
   (f_genericProfilesJScrollPane :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jLabel3 :initform nil)
   (f_jPanel1 :initform nil)
   (f_newProfileJButton :initform nil)
   (f_newProfileJDialog :initform nil)
   (f_newProfileNameJLabel :initform nil)
   (f_newProfileNameJTextField :initform nil)
   (f_okNewProfileJButton :initform nil)
   (f_savedCaptureJRadioButton :initform nil)
   (f_screenCaptureJRadioButton :initform nil)))

(JR.registerInterfaces (quote GenericModuleConfigurationJPanel) (quote (GenericModuleConfigurationInterface )))

    
(defun GenericModuleConfigurationJPanel.jnew_0 ()
  (let ((this (make-instance 'GenericModuleConfigurationJPanel)))
    (GenericModuleConfigurationJPanel.jinit_0 this)
    this))

(defun GenericModuleConfigurationJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_stringUtil) (StringUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)
        (jm_setGenericProfiles_1 this (GenericProfiles.jnew_1 (GenericProfiles.jstatic_DEFAULT_FILE)))
        (jm_selectFirstElement_0 this)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this GenericModuleConfigurationJPanel))
  (let (l_newProfileJDialogLayout l_jPanel1Layout l_genericProfilesJPanelLayout l_blankGenericProfileActionsJPanelLayout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_newProfileJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_okNewProfileJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_newProfileNameJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_newProfileNameJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_buttonGroup2) (ButtonGroup.jnew_0))
        (setf (JR.lexicalField this 'f_genericJTabbedPane) (JTabbedPane.jnew_0))
        (setf (JR.lexicalField this 'f_genericProfilesJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_genericProfilesJScrollPane) (JScrollPane.jnew_0))
        (setf (JR.lexicalField this 'f_genericProfilesJList) (JList.jnew_0))
        (setf (JR.lexicalField this 'f_newProfileJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_deleteProfileJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_screenCaptureJRadioButton) (JRadioButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_savedCaptureJRadioButton) (JRadioButton.jnew_0))
        (setf (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_captureComparisonJCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel3) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_blankGenericProfileActionsJPanel) (JPanel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_newProfileJDialog) (Dimension.jnew_2 250 150))
        (jm_setResizable_1 (JR.lexicalField this 'f_newProfileJDialog) nil)
        (jm_setText_1 (JR.lexicalField this 'f_okNewProfileJButton) "Ok")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okNewProfileJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okNewProfileJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_newProfileNameJLabel) "New Profile Name")
        (setf l_newProfileJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_newProfileJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_newProfileJDialog)) l_newProfileJDialogLayout)
        (jm_setHorizontalGroup_1 l_newProfileJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_newProfileJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_createSequentialGroup_0 l_newProfileJDialogLayout) (jm_addGroup_1 (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_newProfileJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_newProfileJDialogLayout) 80 80 80) (JR.lexicalField this 'f_newProfileNameJLabel))) (jm_addComponent_4 (jm_addGap_3 (jm_createSequentialGroup_0 l_newProfileJDialogLayout) 30 30 30) (JR.lexicalField this 'f_newProfileNameJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 180 (GroupLayout.jstatic_PREFERRED_SIZE))) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_newProfileJDialogLayout) 100 100 100) (JR.lexicalField this 'f_okNewProfileJButton)))) 35 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_newProfileJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_newProfileJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addGap_3 (jm_addComponent_4 (jm_addGap_3 (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_newProfileJDialogLayout) 10 10 10) (JR.lexicalField this 'f_newProfileNameJLabel)) 16 16 16) (JR.lexicalField this 'f_newProfileNameJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) 20 20 20) (JR.lexicalField this 'f_okNewProfileJButton))))
        (jm_setLayout_1 this (GridLayout.jnew_2 1 0))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 400 300))
        (jm_setPreferredSize_1 this (Dimension.jnew_2 700 700))
        (jm_setToolTipText_1 (JR.lexicalField this 'f_genericJTabbedPane) (slot-value (JR.lexicalField this 'f_stringUtil) 'f_EMPTY_STRING))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_genericJTabbedPane) (Dimension.jnew_2 800 600))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_genericProfilesJPanel) (Dimension.jnew_2 400 300))
        (jm_setPreferredSize_1 (JR.lexicalField this 'f_genericProfilesJPanel) (Dimension.jnew_2 0 0))
        (jm_addListSelectionListener_1 (JR.lexicalField this 'f_genericProfilesJList) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_genericProfilesJListValueChanged_1 this l_evt)))))) (JR.superInit "ListSelectionListener" 0 janon ) janon))
        (jm_setViewportView_1 (JR.lexicalField this 'f_genericProfilesJScrollPane) (JR.lexicalField this 'f_genericProfilesJList))
        (jm_setText_1 (JR.lexicalField this 'f_newProfileJButton) "New")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_newProfileJButton) "Creates a new profile")
        (jm_addActionListener_1 (JR.lexicalField this 'f_newProfileJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_newProfileJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_deleteProfileJButton) "Delete")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_deleteProfileJButton) "Deletes the selected profile")
        (jm_addActionListener_1 (JR.lexicalField this 'f_deleteProfileJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_deleteProfileJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setPreferredSize_1 (JR.lexicalField this 'f_jPanel1) (Dimension.jnew_2 1000 100))
        (jm_setText_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) "Screen Captures")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) "Records the screen into memory for logical processing")
        (jm_setBorder_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_screenCaptureJRadioButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Profile Options")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Process From:")
        (jm_setText_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) "Saved Images")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) "Loads images from files for logical processing.  Usually for debugging your profile actions")
        (jm_setBorder_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_savedCaptureJRadioButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) "Motion Analysis")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) "Uses image comparison and contraints to locate moving objects")
        (jm_setBorder_1 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_captureMotionAnalysisJCheckBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_captureComparisonJCheckBox) "Comparison")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_captureComparisonJCheckBox) "Compares the last two input images for multi image logic")
        (jm_setBorder_1 (JR.lexicalField this 'f_captureComparisonJCheckBox) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_captureComparisonJCheckBox) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_captureComparisonJCheckBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_captureComparisonJCheckBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel3) "Image Processing:")
        (jm_setToolTipText_1 (JR.lexicalField this 'f_jLabel3) "Turns on/off various extended image processing")
        (setf l_jPanel1Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel1)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) l_jPanel1Layout)
        (jm_setHorizontalGroup_1 l_jPanel1Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addGroup_1 (jm_createSequentialGroup_0 l_jPanel1Layout) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_screenCaptureJRadioButton)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_jLabel2)) (JR.lexicalField this 'f_savedCaptureJRadioButton)) (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox)) (JR.lexicalField this 'f_captureComparisonJCheckBox)) (JR.lexicalField this 'f_jLabel3))) 22 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_jPanel1Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addGap_3 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addGap_3 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_jPanel1Layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel2)) 7 7 7) (JR.lexicalField this 'f_screenCaptureJRadioButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_savedCaptureJRadioButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel3)) 7 7 7) (JR.lexicalField this 'f_captureComparisonJCheckBox)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox)) 106 (Short.jstatic_MAX_VALUE))))
        (setf l_genericProfilesJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_genericProfilesJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_genericProfilesJPanel) l_genericProfilesJPanelLayout)
        (jm_setHorizontalGroup_1 l_genericProfilesJPanelLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_genericProfilesJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_createSequentialGroup_0 l_genericProfilesJPanelLayout) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_genericProfilesJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_genericProfilesJPanelLayout) (JR.lexicalField this 'f_newProfileJButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_deleteProfileJButton))) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_createSequentialGroup_0 l_genericProfilesJPanelLayout) (JR.lexicalField this 'f_genericProfilesJScrollPane) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) 119 (Short.jstatic_MAX_VALUE)))))))
        (jm_setVerticalGroup_1 l_genericProfilesJPanelLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_genericProfilesJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_genericProfilesJPanelLayout) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_genericProfilesJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_newProfileJButton)) (JR.lexicalField this 'f_deleteProfileJButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_4 (jm_createParallelGroup_1 l_genericProfilesJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) 246 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_genericProfilesJScrollPane) (GroupLayout.jstatic_DEFAULT_SIZE) 246 (Short.jstatic_MAX_VALUE)))))
        (jm_addTab_2 (JR.lexicalField this 'f_genericJTabbedPane) "Profiles" (JR.lexicalField this 'f_genericProfilesJPanel))
        (setf l_blankGenericProfileActionsJPanelLayout (GroupLayout.jnew_1 (JR.lexicalField this 'f_blankGenericProfileActionsJPanel)))
        (jm_setLayout_1 (JR.lexicalField this 'f_blankGenericProfileActionsJPanel) l_blankGenericProfileActionsJPanelLayout)
        (jm_setHorizontalGroup_1 l_blankGenericProfileActionsJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_blankGenericProfileActionsJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 395 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_blankGenericProfileActionsJPanelLayout (jm_addGap_3 (jm_createParallelGroup_1 l_blankGenericProfileActionsJPanelLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 275 (Short.jstatic_MAX_VALUE)))
        (jm_addTab_2 (JR.lexicalField this 'f_genericJTabbedPane) "Actions" (JR.lexicalField this 'f_blankGenericProfileActionsJPanel))
        (jm_add_1 this (JR.lexicalField this 'f_genericJTabbedPane)))))

    
(unless (fboundp 'jm_savedCaptureJRadioButtonActionPerformed_1) (cl-defgeneric jm_savedCaptureJRadioButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_savedCaptureJRadioButtonActionPerformed_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isSelected_0 (JR.lexicalField this 'f_savedCaptureJRadioButton))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Selected" this "savedCaptureJRadioButtonActionPerformed")
                (jm_add_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (jm_remove_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (jm_setSelected_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) nil)
                (jm_save_0 (jm_getGenericProfiles_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "savedCaptureJRadioButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_screenCaptureJRadioButtonActionPerformed_1) (cl-defgeneric jm_screenCaptureJRadioButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_screenCaptureJRadioButtonActionPerformed_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isSelected_0 (JR.lexicalField this 'f_screenCaptureJRadioButton))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Selected" this "screenCaptureJRadioButtonActionPerformed")
                (jm_add_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (jm_remove_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (jm_setSelected_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) nil)
                (jm_save_0 (jm_getGenericProfiles_0 this))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "screenCaptureJRadioButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_captureMotionAnalysisJCheckBoxActionPerformed_1) (cl-defgeneric jm_captureMotionAnalysisJCheckBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_captureMotionAnalysisJCheckBoxActionPerformed_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isSelected_0 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox))
                (progn
                (jm_add_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_MOTION)))
                (progn
                (jm_remove_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_MOTION))))
            (jm_save_0 (jm_getGenericProfiles_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "captureComparisonJCheckBoxActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_captureComparisonJCheckBoxActionPerformed_1) (cl-defgeneric jm_captureComparisonJCheckBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_captureComparisonJCheckBoxActionPerformed_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isSelected_0 (JR.lexicalField this 'f_captureComparisonJCheckBox))
                (progn
                (jm_add_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_COMPARISON)))
                (progn
                (jm_remove_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_COMPARISON))))
            (jm_save_0 (jm_getGenericProfiles_0 this))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "captureComparisonJCheckBoxActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_updateProfileUI_1) (cl-defgeneric jm_updateProfileUI_1 (this p1)))
(cl-defmethod jm_updateProfileUI_1 ((this GenericModuleConfigurationJPanel) l_profileNameString)
  (let (l_genericProfileActionsJPanel l_layout)
    (cl-block jreturn
        (jm_removeAll_0 (jm_getBlankGenericProfileActionsJPanel_0 this))
        (if (not (null l_profileNameString))
            (progn
            (setf l_genericProfileActionsJPanel (GenericProfileActionsJPanel.jnew_0))
            (jm_setSelectedGenericProfile_1 this (jm_get_1 (jm_getGenericProfiles_0 this) l_profileNameString))
            (jm_setGenericProfileActions_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileActions.jnew_2 l_genericProfileActionsJPanel l_profileNameString))
            (jm_setGenericProfileActions_1 l_genericProfileActionsJPanel (jm_getGenericProfileActions_0 (jm_getSelectedGenericProfile_0 this)))
            (jm_selectFirstElement_0 l_genericProfileActionsJPanel)
            (setf l_layout (jm_getLayout_0 (jm_getBlankGenericProfileActionsJPanel_0 this)))
            (jm_setHorizontalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 395 (Short.jstatic_MAX_VALUE)) l_genericProfileActionsJPanel (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (jm_setVerticalGroup_1 l_layout (jm_addComponent_4 (jm_addGap_3 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) 0 256 (Short.jstatic_MAX_VALUE)) l_genericProfileActionsJPanel (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))
            (jm_updateProfileOptions_0 this)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Setting Configuration Profile JPanel" this "updateProfileUI"))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Null Configuration Profile" this "updateProfileUI"))))))

    
(unless (fboundp 'jm_selectFirstElement_0) (cl-defgeneric jm_selectFirstElement_0 (this)))
(cl-defmethod jm_selectFirstElement_0 ((this GenericModuleConfigurationJPanel))
  (let ()
    (cl-block jreturn
        (jm_setModel_1 (JR.lexicalField this 'f_genericProfilesJList) (jm_getListModel_0 (jm_getDefaultListModelHelper_0 (jm_getGenericProfiles_0 this))))
        (if (> (jm_getSize_0 (jm_getModel_0 (JR.lexicalField this 'f_genericProfilesJList))) 0)
            (progn
            (jm_setSelectedValue_2 (JR.lexicalField this 'f_genericProfilesJList) (jm_getElementAt_1 (jm_getModel_0 (JR.lexicalField this 'f_genericProfilesJList)) 0) t)
            (jm_updateProfileUI_1 this (jm_getElementAt_1 (jm_getModel_0 (JR.lexicalField this 'f_genericProfilesJList)) 0)))))))

    
(unless (fboundp 'jm_updateProfileOptions_0) (cl-defgeneric jm_updateProfileOptions_0 (this)))
(cl-defmethod jm_updateProfileOptions_0 ((this GenericModuleConfigurationJPanel))
  (let (l_genericProfile l_vector l_size l_genericProfileDataWorkerType l_index)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "updateProfileOptions")
        (setf l_genericProfile (jm_getSelectedGenericProfile_0 this))
        (setf l_vector (jm_getGenericProfileDataWorkerTypeVector_0 l_genericProfile))
        (jm_setSelected_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) nil)
        (jm_setSelected_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) nil)
        (jm_setSelected_1 (JR.lexicalField this 'f_captureComparisonJCheckBox) nil)
        (jm_setSelected_1 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) nil)
        (setf l_size (jm_size_0 l_vector))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_genericProfileDataWorkerType (jm_get_1 l_vector l_index))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (JR.concat (jm_getName_0 l_genericProfile) " has GenericProfileDataWorkerType: ") (jm_toString_0 l_genericProfileDataWorkerType)) this "updateProfileOptions")
            (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Screen Capture Selected" this "updateProfileOptions")
                (jm_setSelected_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) t))
                (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_SAVED_CAPTURE))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Saved Capture Selected" this "updateProfileOptions")
                (jm_setSelected_1 (JR.lexicalField this 'f_savedCaptureJRadioButton) t))
                (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_COMPARISON))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Checking Comparison Box" this "updateProfileOptions")
                (jm_setSelected_1 (JR.lexicalField this 'f_captureComparisonJCheckBox) t))
                (if (eq l_genericProfileDataWorkerType (GenericProfileDataWorkerType.jstatic_MOTION))
                (progn
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Checking Motion Box" this "updateProfileOptions")
                (jm_setSelected_1 (JR.lexicalField this 'f_captureMotionAnalysisJCheckBox) t)))))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (if (and (not (jm_isSelected_0 (JR.lexicalField this 'f_screenCaptureJRadioButton))) (not (jm_isSelected_0 (JR.lexicalField this 'f_savedCaptureJRadioButton))))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_screenCaptureJRadioButton) t)
            (jm_add_1 (jm_getSelectedGenericProfile_0 this) (GenericProfileDataWorkerType.jstatic_SCREEN_CAPTURE))))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END) this "updateProfileOptions"))))

    
(unless (fboundp 'jm_getBlankGenericProfileActionsJPanel_0) (cl-defgeneric jm_getBlankGenericProfileActionsJPanel_0 (this)))
(cl-defmethod jm_getBlankGenericProfileActionsJPanel_0 ((this GenericModuleConfigurationJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_blankGenericProfileActionsJPanel)))))

    
(unless (fboundp 'jm_setBlankGenericProfileActionsJPanel_1) (cl-defgeneric jm_setBlankGenericProfileActionsJPanel_1 (this p1)))
(cl-defmethod jm_setBlankGenericProfileActionsJPanel_1 ((this GenericModuleConfigurationJPanel) l_blankGenericProfileActionsJPanel)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_blankGenericProfileActionsJPanel) l_blankGenericProfileActionsJPanel))))

    
(unless (fboundp 'jm_getGenericProfiles_0) (cl-defgeneric jm_getGenericProfiles_0 (this)))
(cl-defmethod jm_getGenericProfiles_0 ((this GenericModuleConfigurationJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_genericProfiles)))))

    
(unless (fboundp 'jm_setGenericProfiles_1) (cl-defgeneric jm_setGenericProfiles_1 (this p1)))
(cl-defmethod jm_setGenericProfiles_1 ((this GenericModuleConfigurationJPanel) l_genericProfiles)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_genericProfiles) l_genericProfiles))))

    
(unless (fboundp 'jm_getSelectedGenericProfile_0) (cl-defgeneric jm_getSelectedGenericProfile_0 (this)))
(cl-defmethod jm_getSelectedGenericProfile_0 ((this GenericModuleConfigurationJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_selectedGenericProfile)))))

    
(unless (fboundp 'jm_setSelectedGenericProfile_1) (cl-defgeneric jm_setSelectedGenericProfile_1 (this p1)))
(cl-defmethod jm_setSelectedGenericProfile_1 ((this GenericModuleConfigurationJPanel) l_selectedGenericProfile)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_selectedGenericProfile) l_selectedGenericProfile))))

    
(unless (fboundp 'jm_genericProfilesJListValueChanged_1) (cl-defgeneric jm_genericProfilesJListValueChanged_1 (this p1)))
(cl-defmethod jm_genericProfilesJListValueChanged_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let (l_profileNameString)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_profileNameString (jm_getSelectedValue_0 (JR.lexicalField this 'f_genericProfilesJList)))
            (jm_updateProfileUI_1 this l_profileNameString)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "genericProfilesJListValueChanged" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_deleteProfileJButtonActionPerformed_1) (cl-defgeneric jm_deleteProfileJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_deleteProfileJButtonActionPerformed_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let (l_anyType l_nextSelectedValueString l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_anyType (jm_getSelectedValues_0 (JR.lexicalField this 'f_genericProfilesJList)))
            (progn
                (setf l_index 0)
                (cl-block jbreak (while (< l_index (length l_anyType))
                    (cl-block jcontinue
                (setf l_nextSelectedValueString (aref l_anyType l_index))
                (jm_remove_1 (jm_getGenericProfiles_0 this) l_nextSelectedValueString))
                    (setf l_index (JR.i32 (+ l_index 1))))))
            (jm_selectFirstElement_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "deleteProfileJButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_okNewProfileJButtonActionPerformed_1) (cl-defgeneric jm_okNewProfileJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okNewProfileJButtonActionPerformed_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let (l_newProfileName)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_newProfileName (jm_getText_0 (JR.lexicalField this 'f_newProfileNameJTextField)))
            (jm_add_1 (jm_getGenericProfiles_0 this) l_newProfileName)
            (jm_setModel_1 (JR.lexicalField this 'f_genericProfilesJList) (jm_getListModel_0 (jm_getDefaultListModelHelper_0 (jm_getGenericProfiles_0 this))))
            (jm_setSelectedValue_2 (JR.lexicalField this 'f_genericProfilesJList) l_newProfileName t)
            (jm_setVisible_1 (JR.lexicalField this 'f_newProfileJDialog) nil)
            (jm_updateProfileUI_1 this l_newProfileName)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "okNewProfileJButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_newProfileJButtonActionPerformed_1) (cl-defgeneric jm_newProfileJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_newProfileJButtonActionPerformed_1 ((this GenericModuleConfigurationJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (JR.lexicalField this 'f_newProfileJDialog) t))))
(JR.inheritStatics "GenericModuleConfigurationJPanel" "JPanel")
(JR.inheritStatics "GenericModuleConfigurationJPanel" "GenericModuleConfigurationInterface")


(JR.classPackage "GenericModuleConfigurationJPanel" "org.allbinary.input.automation.module.generic.configuration")

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_2 (ListSelectionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_valueChanged_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_6 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_7 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_8 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_module_generic_configuration_GenericModuleConfigurationJPanel_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

