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
;;;; package org.allbinary.graphics.j2me.workarea.properties

(defclass PropertiesJPanel (JPanel)
  ((f_rotateJButton :initform nil)
   (f_copyVerticalJButton :initform nil)
   (f_leftJButton :initform nil)
   (f_rotateJPanel :initform nil)
   (f_angleJTextField :initform nil)
   (f_workAreaPropertiesJPanel :initform nil)
   (f_modifierJPanel :initform nil)
   (f_upJButton :initform nil)
   (f_jPanel8 :initform nil)
   (f_downJButton :initform nil)
   (f_jPanel7 :initform nil)
   (f_rightJButton :initform nil)
   (f_copyHorizontalJButton :initform nil)))

    
(defun PropertiesJPanel.jnew_0 ()
  (let ((this (make-instance 'PropertiesJPanel)))
    (PropertiesJPanel.jinit_0 this)
    this))

(defun PropertiesJPanel.jinit_0 (this)
  (JR.superInit "JPanel" 0 this)
    
    
    
    
    
    
    
    
    
    
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_set_1) (cl-defgeneric jm_set_1 (this p1)))
(cl-defmethod jm_set_1 ((this PropertiesJPanel) l_panel)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_workAreaPropertiesJPanel) l_panel)
        (jm_repaint_0 this))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this PropertiesJPanel))
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_workAreaPropertiesJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_modifierJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_copyVerticalJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_copyHorizontalJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_rotateJPanel) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_rotateJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_angleJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel7) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_upJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_downJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel8) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_leftJButton) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_rightJButton) (JButton.jnew_0))
        (jm_setLayout_1 this (GridLayout.jnew_2 2 1))
        (jm_setLayout_1 (JR.lexicalField this 'f_workAreaPropertiesJPanel) (GridLayout.jnew_0))
        (jm_add_1 this (JR.lexicalField this 'f_workAreaPropertiesJPanel))
        (jm_setLayout_1 (JR.lexicalField this 'f_modifierJPanel) (GridLayout.jnew_2 6 0))
        (jm_setFont_1 (JR.lexicalField this 'f_copyVerticalJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_copyVerticalJButton) "Copy Vertical")
        (jm_add_1 (JR.lexicalField this 'f_modifierJPanel) (JR.lexicalField this 'f_copyVerticalJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_copyHorizontalJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_copyHorizontalJButton) "Copy Horizontal")
        (jm_add_1 (JR.lexicalField this 'f_modifierJPanel) (JR.lexicalField this 'f_copyHorizontalJButton))
        (jm_setLayout_1 (JR.lexicalField this 'f_rotateJPanel) (GridLayout.jnew_2 1 2))
        (jm_setFont_1 (JR.lexicalField this 'f_rotateJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_rotateJButton) "Rotate")
        (jm_add_1 (JR.lexicalField this 'f_rotateJPanel) (JR.lexicalField this 'f_rotateJButton))
        (jm_setText_1 (JR.lexicalField this 'f_angleJTextField) "Angle")
        (jm_add_1 (JR.lexicalField this 'f_rotateJPanel) (JR.lexicalField this 'f_angleJTextField))
        (jm_add_1 (JR.lexicalField this 'f_modifierJPanel) (JR.lexicalField this 'f_rotateJPanel))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel7) (GridLayout.jnew_2 1 2))
        (jm_setFont_1 (JR.lexicalField this 'f_upJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_upJButton) "Up")
        (jm_add_1 (JR.lexicalField this 'f_jPanel7) (JR.lexicalField this 'f_upJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_downJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_downJButton) "Down")
        (jm_add_1 (JR.lexicalField this 'f_jPanel7) (JR.lexicalField this 'f_downJButton))
        (jm_add_1 (JR.lexicalField this 'f_modifierJPanel) (JR.lexicalField this 'f_jPanel7))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel8) (GridLayout.jnew_2 1 2))
        (jm_setFont_1 (JR.lexicalField this 'f_leftJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_leftJButton) "Left")
        (jm_add_1 (JR.lexicalField this 'f_jPanel8) (JR.lexicalField this 'f_leftJButton))
        (jm_setFont_1 (JR.lexicalField this 'f_rightJButton) (Font.jnew_3 "Dialog" 0 10))
        (jm_setText_1 (JR.lexicalField this 'f_rightJButton) "Right")
        (jm_add_1 (JR.lexicalField this 'f_jPanel8) (JR.lexicalField this 'f_rightJButton))
        (jm_add_1 (JR.lexicalField this 'f_modifierJPanel) (JR.lexicalField this 'f_jPanel8))
        (jm_add_1 this (JR.lexicalField this 'f_modifierJPanel)))))
(JR.inheritStatics "PropertiesJPanel" "JPanel")


(JR.classPackage "PropertiesJPanel" "org.allbinary.graphics.j2me.workarea.properties")

