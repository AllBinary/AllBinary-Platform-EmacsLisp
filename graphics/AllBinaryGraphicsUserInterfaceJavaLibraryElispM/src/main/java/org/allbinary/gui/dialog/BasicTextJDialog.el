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
;;;; package org.allbinary.gui.dialog

(defclass BasicTextJDialog (JDialog)
  ((f_closeListenerInterface :initform nil)
   (f_jButton1 :initform nil)
   (f_textJLabel :initform nil)))

    
(defun BasicTextJDialog.jnew_3 (l_parent l_modal l_text)
  (let ((this (make-instance 'BasicTextJDialog)))
    (BasicTextJDialog.jinit_3 this l_parent l_modal l_text)
    this))

(defun BasicTextJDialog.jinit_3 (this l_parent l_modal l_text)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JDialog" 2 this l_parent l_modal)
    
    
     nil)
        (jm_initComponents_0 this)
        (jm_setText_1 this l_text)))
  this)

    
(unless (fboundp 'jm_setText_1) (cl-defgeneric jm_setText_1 (this p1)))
(cl-defmethod jm_setText_1 ((this BasicTextJDialog) l_text)
  (let ()
    (cl-block jreturn
        (jm_setText_1 (JR.lexicalField this 'f_textJLabel) l_text))))

    
(unless (fboundp 'jm_addCloseListener_1) (cl-defgeneric jm_addCloseListener_1 (this p1)))
(cl-defmethod jm_addCloseListener_1 ((this BasicTextJDialog) l_closeListenerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_closeListenerInterface) l_closeListenerInterface))))

    
(defun BasicTextJDialog.jnew_1 (l_text)
  (let ((this (make-instance 'BasicTextJDialog)))
    (BasicTextJDialog.jinit_1 this l_text)
    this))

(defun BasicTextJDialog.jinit_1 (this l_text)
  (JR.superInit "JDialog" 0 this)
    
    
    
  (let ()
    (cl-block jreturn
        (jm_initComponents_0 this)
        (jm_setText_1 (JR.lexicalField this 'f_textJLabel) l_text)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this BasicTextJDialog))
  (let (l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jButton1) (JButton.jnew_0))
        (setf (JR.lexicalField this 'f_textJLabel) (JLabel.jnew_0))
        (jm_setDefaultCloseOperation_1 this (WindowConstants.jstatic_DISPOSE_ON_CLOSE))
        (jm_setText_1 (JR.lexicalField this 'f_jButton1) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_jButton1) (let ((janon (make-instance 'JAnonymous_org_allbinary_gui_dialog_BasicTextJDialog_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jButton1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (jm_setText_1 (JR.lexicalField this 'f_textJLabel) "No Text Set")
        (setf l_layout (GroupLayout.jnew_1 (jm_getContentPane_0 this)))
        (jm_setLayout_1 (jm_getContentPane_0 this) l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_createSequentialGroup_0 l_layout) (jm_addGroup_1 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_layout) 80 80 80) (JR.lexicalField this 'f_jButton1))) (jm_addComponent_4 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (JR.lexicalField this 'f_textJLabel) (GroupLayout.jstatic_DEFAULT_SIZE) 184 (Short.jstatic_MAX_VALUE)))))))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addComponent_1 (jm_addGap_3 (jm_addComponent_4 (jm_addGap_3 (jm_createSequentialGroup_0 l_layout) 20 20 20) (JR.lexicalField this 'f_textJLabel) (GroupLayout.jstatic_PREFERRED_SIZE) 20 (GroupLayout.jstatic_PREFERRED_SIZE)) 30 30 30) (JR.lexicalField this 'f_jButton1))))
        (jm_pack_0 this))))

    
(unless (fboundp 'jm_jButton1ActionPerformed_1) (cl-defgeneric jm_jButton1ActionPerformed_1 (this p1)))
(cl-defmethod jm_jButton1ActionPerformed_1 ((this BasicTextJDialog) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 this nil)
        (if (not (null (JR.lexicalField this 'f_closeListenerInterface)))
            (progn
            (jm_onClose_0 (JR.lexicalField this 'f_closeListenerInterface)))))))

    
(defun BasicTextJDialog.jm_main_1 (l_args)
  (let ()
    (cl-block jreturn
        (EventQueue.jm_invokeLater_1 (let ((janon (make-instance 'JAnonymous_org_allbinary_gui_dialog_BasicTextJDialog_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (let ((this janonSelf))
  (let ()
    (cl-block jreturn
                (jm_setVisible_1 (BasicTextJDialog.jnew_3 (JFrame.jnew_0) t "Test") t))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))
(JR.inheritStatics "BasicTextJDialog" "JDialog")


(JR.classPackage "BasicTextJDialog" "org.allbinary.gui.dialog")

(defclass JAnonymous_org_allbinary_gui_dialog_BasicTextJDialog_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_gui_dialog_BasicTextJDialog_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_gui_dialog_BasicTextJDialog_2 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_gui_dialog_BasicTextJDialog_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

