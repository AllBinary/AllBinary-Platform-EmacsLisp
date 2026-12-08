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
;;;; package org.allbinary.input.automation.actions.script.condition.processors.input

(defclass KeyboardActionScriptInputJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_keyActionScriptInputInterface :initform nil)
   (f_addKeyJLabel :initform nil)
   (f_delayBetweenJLabel :initform nil)
   (f_delayJTextField :initform nil)
   (f_holdTimeJLabel :initform nil)
   (f_inputAutomationTypeJComboBox :initform nil)
   (f_inputTypeJLabel :initform nil)
   (f_jLabel1 :initform nil)
   (f_jPanel1 :initform nil)
   (f_keyActionJButton :initform nil)
   (f_keyActionJDialog :initform nil)
   (f_keyIntegerJComboBox :initform nil)
   (f_keyNameJComboBox :initform nil)
   (f_normalJRadioButton :initform nil)
   (f_okJButton :initform nil)
   (f_pressJRadioButton :initform nil)
   (f_releaseJRadioButton :initform nil)
   (f_sequenceJRadioButton :initform nil)
   (f_simultaneousJRadioButton :initform nil)
   (f_testJLabel :initform nil)
   (f_textJTextField :initform nil)
   (f_timeJTextField :initform nil)
   (f_titleJLabel :initform nil)))

    
(defun KeyboardActionScriptInputJPanel.jnew_1 (l_keyActionScriptInputInterface)
  (let ((this (make-instance 'KeyboardActionScriptInputJPanel)))
    (KeyboardActionScriptInputJPanel.jinit_1 this l_keyActionScriptInputInterface)
    this))

(defun KeyboardActionScriptInputJPanel.jinit_1 (this l_keyActionScriptInputInterface)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_defaultComboBoxModel)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_keyActionScriptInputInterface) l_keyActionScriptInputInterface)
        (setf l_defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (jm_addElement_1 l_defaultComboBoxModel (TempInputRobotNames.jstatic_DX_NAME))
        (jm_addElement_1 l_defaultComboBoxModel (InputRobot.jstatic_NAME))
        (jm_setModel_1 (JR.lexicalField this 'f_inputAutomationTypeJComboBox) l_defaultComboBoxModel)
        (jm_setModel_1 (JR.lexicalField this 'f_keyNameJComboBox) (KeyNameDefaultComboBoxModelFactory.jm_getInstance_0))
        (jm_setModel_1 (JR.lexicalField this 'f_keyIntegerJComboBox) (KeyCharDefaultComboBoxModelFactory.jm_getInstance_0))
        (if (jm_isNormal_0 (JR.lexicalField this 'f_keyActionScriptInputInterface))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_normalJRadioButton) t)
            (jm_setSelected_1 (JR.lexicalField this 'f_pressJRadioButton) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_releaseJRadioButton) nil))
            (if (jm_isPress_0 (JR.lexicalField this 'f_keyActionScriptInputInterface))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_normalJRadioButton) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_pressJRadioButton) t)
            (jm_setSelected_1 (JR.lexicalField this 'f_releaseJRadioButton) nil))
            (if (jm_isRelease_0 (JR.lexicalField this 'f_keyActionScriptInputInterface))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_normalJRadioButton) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_pressJRadioButton) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_releaseJRadioButton) t)))))
        (jm_set_0 this)))
  this)

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this KeyboardActionScriptInputJPanel))
  (let (l_inputTypeComboBoxModel)
    (cl-block jreturn
        (setf l_inputTypeComboBoxModel (jm_getModel_0 (JR.lexicalField this 'f_inputAutomationTypeJComboBox)))
        (jm_setSelectedItem_1 l_inputTypeComboBoxModel (jm_getName_0 (jm_getInputRobotInterface_0 (JR.lexicalField this 'f_keyActionScriptInputInterface))))
        (jm_setText_1 (JR.lexicalField this 'f_textJTextField) (jm_getText_0 (JR.lexicalField this 'f_keyActionScriptInputInterface)))
        (jm_setText_1 (JR.lexicalField this 'f_delayJTextField) (JR.str (jm_getDelayBetweenKeys_0 (JR.lexicalField this 'f_keyActionScriptInputInterface))))
        (jm_setText_1 (JR.lexicalField this 'f_timeJTextField) (JR.str (jm_getTime_0 (JR.lexicalField this 'f_keyActionScriptInputInterface))))
        (jm_log_0 (JR.lexicalField this 'f_keyActionScriptInputInterface)))))

    
(unless (fboundp 'jm_updateInputType_0) (cl-defgeneric jm_updateInputType_0 (this)))
(cl-defmethod jm_updateInputType_0 ((this KeyboardActionScriptInputJPanel))
  (let (l_comboBoxModel l_selectedItem)
    (cl-block jreturn
        (setf l_comboBoxModel (jm_getModel_0 (JR.lexicalField this 'f_inputAutomationTypeJComboBox)))
        (setf l_selectedItem (jm_getSelectedItem_0 l_comboBoxModel))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_selectedItem))
            (progn
            (jm_setInputRobotInterface_1 (JR.lexicalField this 'f_keyActionScriptInputInterface) (jm_get_1 (InputRobotFactory.jm_getInstance_0) l_selectedItem)))))))

    
(unless (fboundp 'jm_getSelectedKey_0) (cl-defgeneric jm_getSelectedKey_0 (this)))
(cl-defmethod jm_getSelectedKey_0 ((this KeyboardActionScriptInputJPanel))
  (let (l_comboBoxModel l_selectedItem)
    (cl-block jreturn
        (setf l_comboBoxModel (jm_getModel_0 (JR.lexicalField this 'f_keyNameJComboBox)))
        (setf l_selectedItem (jm_getSelectedItem_0 l_comboBoxModel))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_selectedItem))
            (progn
            (cl-return-from jreturn (jm_get_1 (KeySingletonFactory.jm_getHashtable_0) l_selectedItem))))
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_updateKeys_0) (cl-defgeneric jm_updateKeys_0 (this)))
(cl-defmethod jm_updateKeys_0 ((this KeyboardActionScriptInputJPanel))
  (let (l_text)
    (cl-block jreturn
        (setf l_text (jm_getText_0 (JR.lexicalField this 'f_textJTextField)))
        (jm_setText_1 (JR.lexicalField this 'f_keyActionScriptInputInterface) l_text))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this KeyboardActionScriptInputJPanel))
  (let ()
    (cl-block jreturn
        (jm_updateInputType_0 this)
        (jm_updateKeys_0 this)
        (jm_setTime_1 (JR.lexicalField this 'f_keyActionScriptInputInterface) (jm_intValue_0 (jm_getText_0 (JR.lexicalField this 'f_timeJTextField))))
        (jm_log_0 (JR.lexicalField this 'f_keyActionScriptInputInterface)))))

    
(unless (fboundp 'jm_getKeyActionJDialog_0) (cl-defgeneric jm_getKeyActionJDialog_0 (this)))
(cl-defmethod jm_getKeyActionJDialog_0 ((this KeyboardActionScriptInputJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_keyActionJDialog)))))

    
(unless (fboundp 'jm_setKeyActionJDialog_1) (cl-defgeneric jm_setKeyActionJDialog_1 (this p1)))
(cl-defmethod jm_setKeyActionJDialog_1 ((this KeyboardActionScriptInputJPanel) l_keyActionJDialog)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_keyActionJDialog) l_keyActionJDialog))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this KeyboardActionScriptInputJPanel))
  (let (l_keyActionJDialogLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_keyActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_titleJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_addKeyJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_keyNameJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_timeJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_holdTimeJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_inputAutomationTypeJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_inputTypeJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_delayJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_delayBetweenJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_testJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_textJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_pressJRadioButton) (JRadioButton.jnew_0))
        (setf (JR.lexicalField this 'f_releaseJRadioButton) (JRadioButton.jnew_0))
        (setf (JR.lexicalField this 'f_normalJRadioButton) (JRadioButton.jnew_0))
        (setf (JR.lexicalField this 'f_simultaneousJRadioButton) (JRadioButton.jnew_0))
        (setf (JR.lexicalField this 'f_sequenceJRadioButton) (JRadioButton.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_okJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_keyIntegerJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_keyActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_keyActionJDialog) (Dimension.jnew_2 255 280))
        (jm_setHorizontalAlignment_1 (JR.lexicalField this 'f_titleJLabel) (SwingConstants.jstatic_CENTER))
        (jm_setText_1 (JR.lexicalField this 'f_titleJLabel) "Keyboard Input Options")
        (jm_setText_1 (JR.lexicalField this 'f_addKeyJLabel) "Add Key:")
        (jm_addActionListener_1 (JR.lexicalField this 'f_keyNameJComboBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_keyNameJComboBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_timeJTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setText_1 (JR.lexicalField this 'f_holdTimeJLabel) "Hold Time (ms):")
        (jm_setText_1 (JR.lexicalField this 'f_inputTypeJLabel) "Input Type:")
        (jm_setText_1 (JR.lexicalField this 'f_delayJTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setText_1 (JR.lexicalField this 'f_delayBetweenJLabel) "Delay Between Keys (ms):")
        (jm_setText_1 (JR.lexicalField this 'f_testJLabel) "Text:")
        (jm_setText_1 (JR.lexicalField this 'f_textJTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setText_1 (JR.lexicalField this 'f_pressJRadioButton) "Press")
        (jm_setBorder_1 (JR.lexicalField this 'f_pressJRadioButton) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_pressJRadioButton) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_pressJRadioButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_pressJRadioButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_releaseJRadioButton) "Release")
        (jm_setBorder_1 (JR.lexicalField this 'f_releaseJRadioButton) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_releaseJRadioButton) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_releaseJRadioButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_releaseJRadioButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setSelected_1 (JR.lexicalField this 'f_normalJRadioButton) t)
        (jm_setText_1 (JR.lexicalField this 'f_normalJRadioButton) "Normal")
        (jm_setBorder_1 (JR.lexicalField this 'f_normalJRadioButton) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_normalJRadioButton) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_normalJRadioButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_4))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_normalJRadioButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setSelected_1 (JR.lexicalField this 'f_simultaneousJRadioButton) t)
        (jm_setText_1 (JR.lexicalField this 'f_simultaneousJRadioButton) "Simultaneous")
        (jm_setBorder_1 (JR.lexicalField this 'f_simultaneousJRadioButton) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_simultaneousJRadioButton) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_simultaneousJRadioButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_5))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_simultaneousJRadioButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_sequenceJRadioButton) "Sequence")
        (jm_setBorder_1 (JR.lexicalField this 'f_sequenceJRadioButton) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_sequenceJRadioButton) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_sequenceJRadioButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_6))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_sequenceJRadioButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_okJButton) "OK")
        (jm_setHorizontalTextPosition_1 (JR.lexicalField this 'f_okJButton) (SwingConstants.jstatic_CENTER))
        (jm_addActionListener_1 (JR.lexicalField this 'f_okJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_7))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_add_1 (JR.lexicalField this 'f_jPanel1) (JR.lexicalField this 'f_okJButton))
        (jm_addActionListener_1 (JR.lexicalField this 'f_keyIntegerJComboBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_8))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_keyIntegerJComboBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_keyActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_keyActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_keyActionJDialog)) l_keyActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_keyActionJDialogLayout (jm_addComponent_4 (jm_addComponent_5 (jm_addGroup_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_keyActionJDialogLayout)) (jm_addGroup_1 (jm_addGroup_1 (jm_addGroup_2 (jm_addGroup_1 (jm_addComponent_4 (jm_addGroup_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_keyActionJDialogLayout) (jm_addComponent_4 (jm_addComponent_4 (jm_createParallelGroup_2 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) nil) (JR.lexicalField this 'f_addKeyJLabel) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_inputTypeJLabel) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addGroup_1 (jm_addComponent_5 (jm_addComponent_4 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (JR.lexicalField this 'f_inputAutomationTypeJComboBox) 0 148 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_textJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING) (GroupLayout.jstatic_DEFAULT_SIZE) 148 (Short.jstatic_MAX_VALUE)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_4 (jm_createSequentialGroup_0 l_keyActionJDialogLayout) (JR.lexicalField this 'f_keyNameJComboBox) 0 101 (Short.jstatic_MAX_VALUE)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_keyIntegerJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) 41 (GroupLayout.jstatic_PREFERRED_SIZE))))) (JR.lexicalField this 'f_testJLabel) (GroupLayout.jstatic_PREFERRED_SIZE) 60 (GroupLayout.jstatic_PREFERRED_SIZE)) (jm_addPreferredGap_3 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_keyActionJDialogLayout) (JR.lexicalField this 'f_normalJRadioButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_pressJRadioButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_releaseJRadioButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 48 (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addComponent_4 (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_keyActionJDialogLayout) (JR.lexicalField this 'f_holdTimeJLabel)) 22 22 22) (JR.lexicalField this 'f_timeJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 113 (Short.jstatic_MAX_VALUE))) (jm_addComponent_4 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_keyActionJDialogLayout) (JR.lexicalField this 'f_delayBetweenJLabel)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 15 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_delayJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 68 (GroupLayout.jstatic_PREFERRED_SIZE))) (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_keyActionJDialogLayout) (JR.lexicalField this 'f_simultaneousJRadioButton)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_sequenceJRadioButton)))))) (JR.lexicalField this 'f_titleJLabel) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_DEFAULT_SIZE) 229 (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_keyActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_keyActionJDialogLayout) (JR.lexicalField this 'f_titleJLabel)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_inputTypeJLabel)) (JR.lexicalField this 'f_inputAutomationTypeJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_addKeyJLabel)) (JR.lexicalField this 'f_keyIntegerJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_keyNameJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_testJLabel)) (JR.lexicalField this 'f_textJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_pressJRadioButton)) (JR.lexicalField this 'f_normalJRadioButton)) (JR.lexicalField this 'f_releaseJRadioButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_holdTimeJLabel)) (JR.lexicalField this 'f_timeJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_delayBetweenJLabel)) (JR.lexicalField this 'f_delayJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_keyActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_simultaneousJRadioButton)) (JR.lexicalField this 'f_sequenceJRadioButton))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 100 0))
        (jm_setText_1 (JR.lexicalField this 'f_keyActionJButton) "Edit")
        (jm_addActionListener_1 (JR.lexicalField this 'f_keyActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_9))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_keyActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Key:")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 49 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_keyActionJButton))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_keyActionJButton)))))))

    
(unless (fboundp 'jm_prependText_1) (cl-defgeneric jm_prependText_1 (this p1)))
(cl-defmethod jm_prependText_1 ((this KeyboardActionScriptInputJPanel) l_integer)
  (let (l_newKey)
    (cl-block jreturn
        (if (not (null l_integer))
            (progn
            (setf l_newKey (JR.concat (JR.concat "&#" (jm_toString_0 l_integer)) ";"))
            (jm_setText_1 (JR.lexicalField this 'f_textJTextField) (JR.concat l_newKey (jm_getText_0 (JR.lexicalField this 'f_textJTextField)))))))))

    
(unless (fboundp 'jm_keyIntegerJComboBoxActionPerformed_1) (cl-defgeneric jm_keyIntegerJComboBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_keyIntegerJComboBoxActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_getSelectedIndex_0 (JR.lexicalField this 'f_keyIntegerJComboBox))
        (jm_setSelectedIndex_1 (JR.lexicalField this 'f_keyNameJComboBox) (jm_getSelectedIndex_0 (JR.lexicalField this 'f_keyIntegerJComboBox))))))

    
(unless (fboundp 'jm_sequenceJRadioButtonActionPerformed_1) (cl-defgeneric jm_sequenceJRadioButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_sequenceJRadioButtonActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (if (jm_isSelected_0 (JR.lexicalField this 'f_sequenceJRadioButton))
            (progn
            (jm_setText_1 (JR.lexicalField this 'f_delayJTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ONE))
            (jm_setSelected_1 (JR.lexicalField this 'f_simultaneousJRadioButton) nil))))))

    
(unless (fboundp 'jm_simultaneousJRadioButtonActionPerformed_1) (cl-defgeneric jm_simultaneousJRadioButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_simultaneousJRadioButtonActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (if (jm_isSelected_0 (JR.lexicalField this 'f_simultaneousJRadioButton))
            (progn
            (jm_setText_1 (JR.lexicalField this 'f_delayJTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
            (jm_setSelected_1 (JR.lexicalField this 'f_sequenceJRadioButton) nil))))))

    
(unless (fboundp 'jm_keyNameJComboBoxActionPerformed_1) (cl-defgeneric jm_keyNameJComboBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_keyNameJComboBoxActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let (l_integer)
    (cl-block jreturn
        (setf l_integer (jm_getSelectedKey_0 this))
        (jm_prependText_1 this l_integer)
        (jm_setSelectedIndex_1 (JR.lexicalField this 'f_keyIntegerJComboBox) (jm_getSelectedIndex_0 (JR.lexicalField this 'f_keyNameJComboBox))))))

    
(unless (fboundp 'jm_okJButtonActionPerformed_1) (cl-defgeneric jm_okJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okJButtonActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_update_0 this)
            (jm_setVisible_1 (jm_getKeyActionJDialog_0 this) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "okButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_keyActionJButtonActionPerformed_1) (cl-defgeneric jm_keyActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_keyActionJButtonActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getKeyActionJDialog_0 this) t))))

    
(unless (fboundp 'jm_normalJRadioButtonActionPerformed_1) (cl-defgeneric jm_normalJRadioButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_normalJRadioButtonActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (if (jm_isSelected_0 (JR.lexicalField this 'f_normalJRadioButton))
            (progn
            (jm_setNormal_0 (JR.lexicalField this 'f_keyActionScriptInputInterface))
            (jm_setSelected_1 (JR.lexicalField this 'f_pressJRadioButton) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_releaseJRadioButton) nil))))))

    
(unless (fboundp 'jm_releaseJRadioButtonActionPerformed_1) (cl-defgeneric jm_releaseJRadioButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_releaseJRadioButtonActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (if (jm_isSelected_0 (JR.lexicalField this 'f_releaseJRadioButton))
            (progn
            (jm_setRelease_1 (JR.lexicalField this 'f_keyActionScriptInputInterface) t)
            (jm_setPress_1 (JR.lexicalField this 'f_keyActionScriptInputInterface) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_pressJRadioButton) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_normalJRadioButton) nil))))))

    
(unless (fboundp 'jm_pressJRadioButtonActionPerformed_1) (cl-defgeneric jm_pressJRadioButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_pressJRadioButtonActionPerformed_1 ((this KeyboardActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (if (jm_isSelected_0 (JR.lexicalField this 'f_pressJRadioButton))
            (progn
            (jm_setPress_1 (JR.lexicalField this 'f_keyActionScriptInputInterface) t)
            (jm_setRelease_1 (JR.lexicalField this 'f_keyActionScriptInputInterface) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_releaseJRadioButton) nil)
            (jm_setSelected_1 (JR.lexicalField this 'f_normalJRadioButton) nil))))))
(JR.inheritStatics "KeyboardActionScriptInputJPanel" "JPanel")


(JR.classPackage "KeyboardActionScriptInputJPanel" "org.allbinary.input.automation.actions.script.condition.processors.input")

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_4 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_4) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_5 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_5) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_6 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_6) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_7 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_7) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_8 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_8) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_9 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_KeyboardActionScriptInputJPanel_9) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

