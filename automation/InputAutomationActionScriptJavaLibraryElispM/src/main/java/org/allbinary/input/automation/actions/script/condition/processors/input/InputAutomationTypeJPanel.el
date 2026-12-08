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

(defclass InputAutomationTypeJPanel (JPanel)
  ((f_inputAutomationTypeJComboBox :initform nil)
   (f_jLabel1 :initform nil)))

    
(defun InputAutomationTypeJPanel.jnew_0 ()
  (let ((this (make-instance 'InputAutomationTypeJPanel)))
    (InputAutomationTypeJPanel.jinit_0 this)
    this))

(defun InputAutomationTypeJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_getInputAutomationTypeJComboBox_0) (cl-defgeneric jm_getInputAutomationTypeJComboBox_0 (this)))
(cl-defmethod jm_getInputAutomationTypeJComboBox_0 ((this InputAutomationTypeJPanel))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_inputAutomationTypeJComboBox)))))

    
(unless (fboundp 'jm_setInputAutomationTypeJComboBox_1) (cl-defgeneric jm_setInputAutomationTypeJComboBox_1 (this p1)))
(cl-defmethod jm_setInputAutomationTypeJComboBox_1 ((this InputAutomationTypeJPanel) l_inputAutomationTypeJComboBox)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationTypeJComboBox) l_inputAutomationTypeJComboBox))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this InputAutomationTypeJPanel))
  (let (l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_inputAutomationTypeJComboBox) (JComboBox.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setModel_1 (JR.lexicalField this 'f_inputAutomationTypeJComboBox) (DefaultComboBoxModel.jnew_1 (vector "DirectX" "DirectX 8" "Low Level" "Java Robot")))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Input Type:")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addPreferredGap_1 (jm_addComponent_1 (jm_createSequentialGroup_0 l_layout) (JR.lexicalField this 'f_jLabel1)) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (JR.lexicalField this 'f_inputAutomationTypeJComboBox) 0 98 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_4 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_inputAutomationTypeJComboBox) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))))
(JR.inheritStatics "InputAutomationTypeJPanel" "JPanel")


(JR.classPackage "InputAutomationTypeJPanel" "org.allbinary.input.automation.actions.script.condition.processors.input")

