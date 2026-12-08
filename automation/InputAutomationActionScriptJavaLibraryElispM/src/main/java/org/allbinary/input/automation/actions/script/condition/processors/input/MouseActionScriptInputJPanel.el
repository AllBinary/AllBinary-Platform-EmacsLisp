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

(defclass MouseActionScriptInputJPanel (JPanel)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_mouseActionScriptInputInterface :initform nil)
   (f_button1JCheckBox :initform nil)
   (f_button2JCheckBox :initform nil)
   (f_inputAutomationTypeJComboBox :initform nil)
   (f_inputTypeJLabel :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jLabel3 :initform nil)
   (f_jLabel4 :initform nil)
   (f_jLabel5 :initform nil)
   (f_jLabel6 :initform nil)
   (f_mouseActionJButton :initform nil)
   (f_mouseActionJDialog :initform nil)
   (f_mouseDelayJTextField :initform nil)
   (f_mouseXJTextField :initform nil)
   (f_mouseYJTextField :initform nil)
   (f_okJButton :initform nil)
   (f_titleJLabel :initform nil)))

    
(defun MouseActionScriptInputJPanel.jnew_1 (l_mouseActionScriptInputInterface)
  (let ((this (make-instance 'MouseActionScriptInputJPanel)))
    (MouseActionScriptInputJPanel.jinit_1 this l_mouseActionScriptInputInterface)
    this))

(defun MouseActionScriptInputJPanel.jinit_1 (this l_mouseActionScriptInputInterface)
  (JR.superInit "JPanel" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let (l_defaultComboBoxModel)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat (slot-value (CommonLabels.jm_getInstance_0) 'f_START) (JR.str l_mouseActionScriptInputInterface)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (jm_initComponents_0 this)
        (setf (JR.lexicalField this 'f_mouseActionScriptInputInterface) l_mouseActionScriptInputInterface)
        (setf l_defaultComboBoxModel (DefaultComboBoxModel.jnew_0))
        (jm_addElement_1 l_defaultComboBoxModel (TempInputRobotNames.jstatic_LOW_NAME))
        (jm_addElement_1 l_defaultComboBoxModel (TempInputRobotNames.jstatic_SYS_NAME))
        (jm_addElement_1 l_defaultComboBoxModel (InputRobot.jstatic_NAME))
        (jm_setModel_1 (JR.lexicalField this 'f_inputAutomationTypeJComboBox) l_defaultComboBoxModel)
        (jm_set_0 this)))
  this)

    
(unless (fboundp 'jm_set_0) (cl-defgeneric jm_set_0 (this)))
(cl-defmethod jm_set_0 ((this MouseActionScriptInputJPanel))
  (let (l_inputTypeComboBoxModel)
    (cl-block jreturn
        (setf l_inputTypeComboBoxModel (jm_getModel_0 (JR.lexicalField this 'f_inputAutomationTypeJComboBox)))
        (jm_setSelectedItem_1 l_inputTypeComboBoxModel (jm_getName_0 (jm_getInputRobotInterface_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface))))
        (if (not (eq (logand (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON1_MASK)) 0))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_button1JCheckBox) t))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_button1JCheckBox) nil)))
        (if (not (eq (logand (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON2_MASK)) 0))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_button2JCheckBox) t))
            (progn
            (jm_setSelected_1 (JR.lexicalField this 'f_button2JCheckBox) nil)))
        (jm_setText_1 (JR.lexicalField this 'f_mouseDelayJTextField) (JR.str (jm_getTime_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface))))
        (jm_setText_1 (JR.lexicalField this 'f_mouseXJTextField) (JR.str (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) 'f_x)))
        (jm_setText_1 (JR.lexicalField this 'f_mouseYJTextField) (JR.str (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) 'f_y)))
        (jm_log_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)))))

    
(unless (fboundp 'jm_updateInputType_0) (cl-defgeneric jm_updateInputType_0 (this)))
(cl-defmethod jm_updateInputType_0 ((this MouseActionScriptInputJPanel))
  (let (l_comboBoxModel l_selectedItem)
    (cl-block jreturn
        (setf l_comboBoxModel (jm_getModel_0 (JR.lexicalField this 'f_inputAutomationTypeJComboBox)))
        (setf l_selectedItem (jm_getSelectedItem_0 l_comboBoxModel))
        (if (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_selectedItem))
            (progn
            (jm_setInputRobotInterface_1 (JR.lexicalField this 'f_mouseActionScriptInputInterface) (jm_get_1 (InputRobotFactory.jm_getInstance_0) l_selectedItem)))))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this MouseActionScriptInputJPanel))
  (let (l_mouseXString l_mouseYString)
    (cl-block jreturn
        (jm_updateInputType_0 this)
        (jm_setTime_1 (JR.lexicalField this 'f_mouseActionScriptInputInterface) (jm_getText_0 (JR.lexicalField this 'f_mouseDelayJTextField)))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Button State: " (JR.str (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)))) this "update")
        (if (jm_isSelected_0 (JR.lexicalField this 'f_button1JCheckBox))
            (progn
            (if (eq (logand (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON1_MASK)) 0)
                (progn
                (jm_setButtonClicks_1 (JR.lexicalField this 'f_mouseActionScriptInputInterface) (logior (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON1_MASK)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Button 1 Selected: " (JR.str (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)))) this "update"))))
            (progn
            (if (not (eq (logand (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON1_MASK)) 0))
                (progn
                (jm_setButtonClicks_1 (JR.lexicalField this 'f_mouseActionScriptInputInterface) (logxor (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON1_MASK)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Button 1 Deselected: " (JR.str (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)))) this "update")))))
        (if (jm_isSelected_0 (JR.lexicalField this 'f_button2JCheckBox))
            (progn
            (if (eq (logand (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON2_MASK)) 0)
                (progn
                (jm_setButtonClicks_1 (JR.lexicalField this 'f_mouseActionScriptInputInterface) (logior (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON2_MASK)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Button 2 Selected: " (JR.str (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)))) this "update"))))
            (progn
            (if (not (eq (logand (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON2_MASK)) 0))
                (progn
                (jm_setButtonClicks_1 (JR.lexicalField this 'f_mouseActionScriptInputInterface) (logxor (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) (InputEvent.jstatic_BUTTON2_MASK)))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Button 2 Deselected: " (JR.str (jm_getButtonClicks_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)))) this "update")))))
        (setf l_mouseXString (jm_getText_0 (JR.lexicalField this 'f_mouseXJTextField)))
        (if (and (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_mouseXString)) (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) l_mouseXString))
            (progn
            (setf (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) 'f_x) (Integer.jm_parseInt_1 l_mouseXString))))
        (setf l_mouseYString (jm_getText_0 (JR.lexicalField this 'f_mouseYJTextField)))
        (if (and (not (jm_isEmpty_1 (StringValidationUtil.jm_getInstance_0) l_mouseYString)) (jm_isNumber_1 (StringValidationUtil.jm_getInstance_0) l_mouseYString))
            (progn
            (setf (slot-value (jm_getPoint_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)) 'f_y) (Integer.jm_parseInt_1 l_mouseYString))))
        (jm_log_0 (JR.lexicalField this 'f_mouseActionScriptInputInterface)))))

    
(unless (fboundp 'jm_getMouseActionJDialog_0) (cl-defgeneric jm_getMouseActionJDialog_0 (this)))
(cl-defmethod jm_getMouseActionJDialog_0 ((this MouseActionScriptInputJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_mouseActionJDialog)))))

    
(unless (fboundp 'jm_setMouseActionJDialog_1) (cl-defgeneric jm_setMouseActionJDialog_1 (this p1)))
(cl-defmethod jm_setMouseActionJDialog_1 ((this MouseActionScriptInputJPanel) l_mouseActionJDialog)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mouseActionJDialog) l_mouseActionJDialog))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this MouseActionScriptInputJPanel))
  (let (l_mouseActionJDialogLayout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_mouseActionJDialog) (JDialog.jnew_0))
        (setf (JR.lexicalField this 'f_titleJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_okJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel3) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_button1JCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_button2JCheckBox) (JCheckBox.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel4) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_mouseXJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel5) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_mouseYJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_inputTypeJLabel) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_inputAutomationTypeJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel6) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_mouseDelayJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_mouseActionJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setMinimumSize_1 (JR.lexicalField this 'f_mouseActionJDialog) (Dimension.jnew_2 275 185))
        (jm_setText_1 (JR.lexicalField this 'f_titleJLabel) "Mouse Input Options")
        (jm_setText_1 (JR.lexicalField this 'f_okJButton) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_okJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_okJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Buttons:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel3) "Move To:")
        (jm_setText_1 (JR.lexicalField this 'f_button1JCheckBox) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ONE))
        (jm_setBorder_1 (JR.lexicalField this 'f_button1JCheckBox) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_button1JCheckBox) (Insets.jnew_4 0 0 0 0))
        (jm_setText_1 (JR.lexicalField this 'f_button2JCheckBox) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_TWO))
        (jm_setBorder_1 (JR.lexicalField this 'f_button2JCheckBox) (BorderFactory.jm_createEmptyBorder_4 0 0 0 0))
        (jm_setMargin_1 (JR.lexicalField this 'f_button2JCheckBox) (Insets.jnew_4 0 0 0 0))
        (jm_addActionListener_1 (JR.lexicalField this 'f_button2JCheckBox) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_button2JCheckBoxActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel4) "x:")
        (jm_setText_1 (JR.lexicalField this 'f_mouseXJTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel5) "y:")
        (jm_setText_1 (JR.lexicalField this 'f_mouseYJTextField) (slot-value (CommonPhoneStrings.jm_getInstance_0) 'f_ZERO))
        (jm_setText_1 (JR.lexicalField this 'f_inputTypeJLabel) "Input Type:")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel6) "Delay:")
        (jm_setText_1 (JR.lexicalField this 'f_mouseDelayJTextField) "100")
        (setf l_mouseActionJDialogLayout (GroupLayout.jnew_1 (jm_getContentPane_0 (JR.lexicalField this 'f_mouseActionJDialog))))
        (jm_setLayout_1 (jm_getContentPane_0 (JR.lexicalField this 'f_mouseActionJDialog)) l_mouseActionJDialogLayout)
        (jm_setHorizontalGroup_1 l_mouseActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout)) (jm_addGroup_2 (jm_addComponent_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_inputTypeJLabel)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addGroup_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (jm_addGroup_1 (jm_addGroup_2 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (JR.lexicalField this 'f_jLabel2)) 25 25 25)) (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jLabel3)) (JR.lexicalField this 'f_jLabel6))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)))) (jm_addGroup_1 (jm_addGroup_1 (jm_addGroup_2 (jm_addGroup_1 (jm_addComponent_5 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_mouseDelayJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 154 (Short.jstatic_MAX_VALUE)) (jm_addGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (JR.lexicalField this 'f_titleJLabel)) 45 45 45)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_inputAutomationTypeJComboBox) 0 154 (Short.jstatic_MAX_VALUE))) (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (JR.lexicalField this 'f_button1JCheckBox)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_button2JCheckBox))) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (jm_addComponent_1 (jm_addPreferredGap_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_okJButton))) (jm_addComponent_4 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (JR.lexicalField this 'f_jLabel4)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 5 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_mouseXJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) 59 (GroupLayout.jstatic_PREFERRED_SIZE)))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_jLabel5)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_mouseYJTextField) (GroupLayout.jstatic_DEFAULT_SIZE) 62 (Short.jstatic_MAX_VALUE)))))))))
        (jm_setVerticalGroup_1 l_mouseActionJDialogLayout (jm_addGroup_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_mouseActionJDialogLayout) (JR.lexicalField this 'f_titleJLabel)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_inputTypeJLabel)) (JR.lexicalField this 'f_inputAutomationTypeJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addGroup_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jLabel2) (GroupLayout.jstatic_PREFERRED_SIZE) 15 (GroupLayout.jstatic_PREFERRED_SIZE)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_button1JCheckBox)) (JR.lexicalField this 'f_button2JCheckBox)))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel6)) (JR.lexicalField this 'f_mouseDelayJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_4 (jm_addComponent_4 (jm_addComponent_1 (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_mouseActionJDialogLayout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel3)) (JR.lexicalField this 'f_jLabel4)) (JR.lexicalField this 'f_jLabel5)) (JR.lexicalField this 'f_mouseYJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_mouseXJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_okJButton)))))
        (jm_setMinimumSize_1 this (Dimension.jnew_2 100 0))
        (jm_setText_1 (JR.lexicalField this 'f_mouseActionJButton) "Edit")
        (jm_addActionListener_1 (JR.lexicalField this 'f_mouseActionJButton) (let ((janon (make-instance 'JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_mouseActionJButtonActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Mouse:")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addPreferredGap_3 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 36 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_mouseActionJButton))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_mouseActionJButton)))))))

    
(unless (fboundp 'jm_button2JCheckBoxActionPerformed_1) (cl-defgeneric jm_button2JCheckBoxActionPerformed_1 (this p1)))
(cl-defmethod jm_button2JCheckBoxActionPerformed_1 ((this MouseActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_okJButtonActionPerformed_1) (cl-defgeneric jm_okJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_okJButtonActionPerformed_1 ((this MouseActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_update_0 this)
            (jm_setVisible_1 (jm_getMouseActionJDialog_0 this) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "okButtonActionPerformed" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_mouseActionJButtonActionPerformed_1) (cl-defgeneric jm_mouseActionJButtonActionPerformed_1 (this p1)))
(cl-defmethod jm_mouseActionJButtonActionPerformed_1 ((this MouseActionScriptInputJPanel) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 (jm_getMouseActionJDialog_0 this) t))))
(JR.inheritStatics "MouseActionScriptInputJPanel" "JPanel")


(JR.classPackage "MouseActionScriptInputJPanel" "org.allbinary.input.automation.actions.script.condition.processors.input")

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_2 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_3 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_input_automation_actions_script_condition_processors_input_MouseActionScriptInputJPanel_3) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

