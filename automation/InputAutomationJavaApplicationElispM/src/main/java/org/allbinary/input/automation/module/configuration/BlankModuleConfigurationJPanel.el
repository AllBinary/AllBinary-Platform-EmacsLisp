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
;;;; package org.allbinary.input.automation.module.configuration

(defclass BlankModuleConfigurationJPanel (JPanel)
  ((f_jLabel1 :initform nil)))

    
(defun BlankModuleConfigurationJPanel.jnew_0 ()
  (let ((this (make-instance 'BlankModuleConfigurationJPanel)))
    (BlankModuleConfigurationJPanel.jinit_0 this)
    this))

(defun BlankModuleConfigurationJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this BlankModuleConfigurationJPanel))
  (let (l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "No Configuration Available")
        (setf l_layout (GroupLayout.jnew_1 this))
        (jm_setLayout_1 this l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_2 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (jm_addGap_3 (jm_addComponent_1 (jm_addContainerGap_2 (jm_createSequentialGroup_0 l_layout) 231 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jLabel1)) 225 225 225)))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (JR.lexicalField this 'f_jLabel1)) 362 (Short.jstatic_MAX_VALUE)))))))
(JR.inheritStatics "BlankModuleConfigurationJPanel" "JPanel")


(JR.classPackage "BlankModuleConfigurationJPanel" "org.allbinary.input.automation.module.configuration")

