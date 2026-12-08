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

(defclass FileJDialog (JDialog)
  ((f_logUtil :initform nil)
   (f_finishedListenerInterface :initform nil)
   (f_jFileChooser1 :initform nil)))

    
(defun FileJDialog.jnew_0 ()
  (let ((this (make-instance 'FileJDialog)))
    (FileJDialog.jinit_0 this)
    this))

(defun FileJDialog.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JDialog" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_initComponents_0 this)
        (jm_setMultiSelectionEnabled_1 (jm_getJFileChooser1_0 this) t)))
  this)

    
(defun FileJDialog.jnew_2 (l_parent l_modal)
  (let ((this (make-instance 'FileJDialog)))
    (FileJDialog.jinit_2 this l_parent l_modal)
    this))

(defun FileJDialog.jinit_2 (this l_parent l_modal)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JDialog" 2 this l_parent l_modal)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
     nil)
        (jm_initComponents_0 this)
        (jm_setMultiSelectionEnabled_1 (jm_getJFileChooser1_0 this) t)))
  this)

    
(unless (fboundp 'jm_addFinishedListener_1) (cl-defgeneric jm_addFinishedListener_1 (this p1)))
(cl-defmethod jm_addFinishedListener_1 ((this FileJDialog) l_finishedListenerInterface)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_finishedListenerInterface) l_finishedListenerInterface))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this FileJDialog))
  (let (l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jFileChooser1) (JFileChooser.jnew_0))
        (jm_setDefaultCloseOperation_1 this (WindowConstants.jstatic_DISPOSE_ON_CLOSE))
        (jm_addActionListener_1 (JR.lexicalField this 'f_jFileChooser1) (let ((janon (make-instance 'JAnonymous_org_allbinary_gui_dialog_FileJDialog_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jFileChooser1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_layout (GroupLayout.jnew_1 (jm_getContentPane_0 this)))
        (jm_setLayout_1 (jm_getContentPane_0 this) l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_add_2 (jm_createParallelGroup_1 l_layout (GroupLayout.jstatic_LEADING)) (GroupLayout.jstatic_TRAILING) (jm_addContainerGap_0 (jm_add_4 (jm_addContainerGap_2 (jm_createSequentialGroup_0 l_layout) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jFileChooser1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))
        (jm_setVerticalGroup_1 l_layout (jm_add_1 (jm_createParallelGroup_1 l_layout (GroupLayout.jstatic_LEADING)) (jm_addContainerGap_2 (jm_add_4 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (JR.lexicalField this 'f_jFileChooser1) (GroupLayout.jstatic_PREFERRED_SIZE) 357 (GroupLayout.jstatic_PREFERRED_SIZE)) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE))))
        (jm_pack_0 this))))

    
(unless (fboundp 'jm_jFileChooser1ActionPerformed_1) (cl-defgeneric jm_jFileChooser1ActionPerformed_1 (this p1)))
(cl-defmethod jm_jFileChooser1ActionPerformed_1 ((this FileJDialog) l_evt)
  (let (l_files)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Starting Action Command: " (JR.str (jm_getActionCommand_0 l_evt))) this "ActionPerformed")
        (setf l_files (jm_getSelectedFiles_0 (jm_getJFileChooser1_0 this)))
        (if (eq (jm_getActionCommand_0 l_evt) (slot-value (jm_getJFileChooser1_0 this) 'f_CANCEL_SELECTION))
            (progn
            (jm_setVisible_1 this nil)))
        (if (eq (jm_getActionCommand_0 l_evt) (slot-value (jm_getJFileChooser1_0 this) 'f_APPROVE_SELECTION))
            (progn
            (if (and (not (null l_files)) (> (length l_files) 0))
                (progn
                (jm_onFiles_1 (JR.lexicalField this 'f_finishedListenerInterface) l_files))))))))

    
(defun FileJDialog.jm_main_1 (l_args)
  (let ()
    (cl-block jreturn
        (EventQueue.jm_invokeLater_1 (let ((janon (make-instance 'JAnonymous_org_allbinary_gui_dialog_FileJDialog_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (let ((this janonSelf))
  (let ()
    (cl-block jreturn
                (jm_setVisible_1 (FileJDialog.jnew_2 (JFrame.jnew_0) t) t))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))

    
(unless (fboundp 'jm_getJFileChooser1_0) (cl-defgeneric jm_getJFileChooser1_0 (this)))
(cl-defmethod jm_getJFileChooser1_0 ((this FileJDialog))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_jFileChooser1)))))

    
(unless (fboundp 'jm_setJFileChooser1_1) (cl-defgeneric jm_setJFileChooser1_1 (this p1)))
(cl-defmethod jm_setJFileChooser1_1 ((this FileJDialog) l_jFileChooser1)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_jFileChooser1) l_jFileChooser1))))
(JR.inheritStatics "FileJDialog" "JDialog")


(JR.classPackage "FileJDialog" "org.allbinary.gui.dialog")

(defclass JAnonymous_org_allbinary_gui_dialog_FileJDialog_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_gui_dialog_FileJDialog_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_gui_dialog_FileJDialog_2 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_gui_dialog_FileJDialog_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

