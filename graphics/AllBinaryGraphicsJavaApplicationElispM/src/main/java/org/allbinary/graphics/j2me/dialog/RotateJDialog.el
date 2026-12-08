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
;;;; package org.allbinary.graphics.j2me.dialog

(defclass RotateJDialog (JDialog)
  ((f_logUtil :initform nil)
   (f_hashMap :initform nil)
   (f_angleIncrementJTextField :initform nil)
   (f_jButton1 :initform nil)
   (f_jLabel1 :initform nil)
   (f_jLabel2 :initform nil)
   (f_jPanel1 :initform nil)
   (f_totalRotationJTextField :initform nil)))

    
(defun RotateJDialog.jnew_2 (l_parent l_modal)
  (let ((this (make-instance 'RotateJDialog)))
    (RotateJDialog.jinit_2 this l_parent l_modal)
    this))

(defun RotateJDialog.jinit_2 (this l_parent l_modal)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "JDialog" 2 this l_parent l_modal)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_hashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
    
    
    
    
    
     nil)
        (jm_initComponents_0 this)))
  this)

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this RotateJDialog))
  (let (l_jPanel1Layout l_layout)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_angleIncrementJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel1) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_totalRotationJTextField) (JTextField.jnew_0))
        (setf (JR.lexicalField this 'f_jLabel2) (JLabel.jnew_0))
        (setf (JR.lexicalField this 'f_jPanel1) (JPanel.jnew_0))
        (setf (JR.lexicalField this 'f_jButton1) (JButton.jnew_0))
        (jm_setDefaultCloseOperation_1 this (WindowConstants.jstatic_DISPOSE_ON_CLOSE))
        (jm_setText_1 (JR.lexicalField this 'f_angleIncrementJTextField) "36")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel1) "Angle Increment:")
        (jm_setText_1 (JR.lexicalField this 'f_totalRotationJTextField) "360")
        (jm_setText_1 (JR.lexicalField this 'f_jLabel2) "Total Angular Rotation:")
        (jm_setText_1 (JR.lexicalField this 'f_jButton1) "OK")
        (jm_addActionListener_1 (JR.lexicalField this 'f_jButton1) (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_jButton1ActionPerformed_1 this l_evt)))))) (JR.superInit "ActionListener" 0 janon ) janon))
        (setf l_jPanel1Layout (GroupLayout.jnew_1 (JR.lexicalField this 'f_jPanel1)))
        (jm_setLayout_1 (JR.lexicalField this 'f_jPanel1) l_jPanel1Layout)
        (jm_setHorizontalGroup_1 l_jPanel1Layout (jm_addGroup_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_2 (jm_addComponent_1 (jm_addGap_3 (jm_createSequentialGroup_0 l_jPanel1Layout) 62 62 62) (JR.lexicalField this 'f_jButton1)) 62 (Short.jstatic_MAX_VALUE))))
        (jm_setVerticalGroup_1 l_jPanel1Layout (jm_addComponent_1 (jm_createParallelGroup_1 l_jPanel1Layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_jButton1)))
        (setf l_layout (GroupLayout.jnew_1 (jm_getContentPane_0 this)))
        (jm_setLayout_1 (jm_getContentPane_0 this) l_layout)
        (jm_setHorizontalGroup_1 l_layout (jm_addComponent_5 (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (jm_addComponent_1 (jm_addComponent_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING)) (JR.lexicalField this 'f_jLabel1)) (JR.lexicalField this 'f_jLabel2))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_UNRELATED)) (jm_addComponent_5 (jm_addComponent_5 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (JR.lexicalField this 'f_totalRotationJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) 31 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_angleIncrementJTextField) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_PREFERRED_SIZE) 31 (GroupLayout.jstatic_PREFERRED_SIZE))))) (JR.lexicalField this 'f_jPanel1) (slot-value (GroupLayout.jstatic_Alignment) 'f_TRAILING) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (Short.jstatic_MAX_VALUE)))
        (jm_setVerticalGroup_1 l_layout (jm_addGroup_1 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_LEADING)) (jm_addContainerGap_0 (jm_addComponent_4 (jm_addPreferredGap_3 (jm_addGroup_1 (jm_addPreferredGap_1 (jm_addGroup_1 (jm_addContainerGap_0 (jm_createSequentialGroup_0 l_layout)) (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_angleIncrementJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel1))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED)) (jm_addComponent_1 (jm_addComponent_4 (jm_createParallelGroup_1 l_layout (slot-value (GroupLayout.jstatic_Alignment) 'f_BASELINE)) (JR.lexicalField this 'f_totalRotationJTextField) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)) (JR.lexicalField this 'f_jLabel2))) (slot-value (LayoutStyle.jstatic_ComponentPlacement) 'f_RELATED) 16 (Short.jstatic_MAX_VALUE)) (JR.lexicalField this 'f_jPanel1) (GroupLayout.jstatic_PREFERRED_SIZE) (GroupLayout.jstatic_DEFAULT_SIZE) (GroupLayout.jstatic_PREFERRED_SIZE)))))
        (jm_pack_0 this))))

    
(unless (fboundp 'jm_jButton1ActionPerformed_1) (cl-defgeneric jm_jButton1ActionPerformed_1 (this p1)))
(cl-defmethod jm_jButton1ActionPerformed_1 ((this RotateJDialog) l_evt)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_put_2 (JR.lexicalField this 'f_hashMap) (JR.str 0) (jm_getText_0 (JR.lexicalField this 'f_angleIncrementJTextField)))
            (jm_put_2 (JR.lexicalField this 'f_hashMap) (JR.str 1) (jm_getText_0 (JR.lexicalField this 'f_totalRotationJTextField)))
            (jm_onHashMap_1 (jm_getParent_0 this) (JR.lexicalField this 'f_hashMap))
            (jm_setVisible_1 this nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "jButton1ActionPerformed"))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun RotateJDialog.jm_main_1 (l_args)
  (let (l_dialog)
    (cl-block jreturn
        (EventQueue.jm_invokeLater_1 (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf) (let ((this janonSelf))
  (let (l_dialog)
    (cl-block jreturn
                (setf l_dialog (RotateJDialog.jnew_2 (JFrame.jnew_0) t))
                (jm_addWindowListener_1 l_dialog (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_3))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_e) (let ((this janonSelf))
  (let ()
    (cl-block jreturn
                        (System.jm_exit_1 0))))))) (JR.superInit "WindowAdapter" 0 janon ) janon))
                (jm_setVisible_1 l_dialog t))))))) (JR.superInit "ARunnable" 0 janon ) janon)))))
(JR.inheritStatics "RotateJDialog" "JDialog")


(JR.classPackage "RotateJDialog" "org.allbinary.graphics.j2me.dialog")

(defclass JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_2 (ARunnable) ((jcallbacks :initform [])))
(JR.defmethod jm_run_0 ((this JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_2)) (funcall (aref (slot-value this 'jcallbacks) 0) this))

(defclass JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_3 (WindowAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_windowClosing_1 ((this JAnonymous_org_allbinary_graphics_j2me_dialog_RotateJDialog_3) l_e) (funcall (aref (slot-value this 'jcallbacks) 0) this l_e))

