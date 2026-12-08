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

(defclass NewWorkAreaJDialog (JDialog)
  ((f_parent :initform nil)
   (f_dimension :initform nil)
   (f_xSizeJTextField :initform nil)
   (f_ySizeJTextField :initform nil)
   (f_nameJTextField :initform nil)))

    
(defun NewWorkAreaJDialog.jnew_4 (l_parent l_modal l_dimension l_newName)
  (let ((this (make-instance 'NewWorkAreaJDialog)))
    (NewWorkAreaJDialog.jinit_4 this l_parent l_modal l_dimension l_newName)
    this))

(defun NewWorkAreaJDialog.jinit_4 (this l_parent l_modal l_dimension l_newName)
  (let (l_submitButton)
    (cl-block jreturn
        (progn (JR.superInit "JDialog" 2 this l_parent l_modal)
    
    
    
    
     nil)
        (condition-case jcaught (progn
            (jm_initComponents_0 this)
            (setf (JR.lexicalField this 'f_parent) l_parent)
            (setf (JR.lexicalField this 'f_xSizeJTextField) (JTextField.jnew_1 "12"))
            (setf (JR.lexicalField this 'f_ySizeJTextField) (JTextField.jnew_1 "12"))
            (setf (JR.lexicalField this 'f_nameJTextField) (JTextField.jnew_1 l_newName))
            (setf (JR.lexicalField this 'f_dimension) l_dimension)
            (setf l_submitButton (JButton.jnew_1 "Ok"))
            (jm_addActionListener_1 l_submitButton (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_1))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                    (condition-case jcaught (progn
                        (jm_disposeNewDialog_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                        nil)) (t (signal (car jcaught) (cdr jcaught))))))))))) (JR.superInit "ActionListener" 0 janon ) janon))
            (jm_setSize_2 this 150 100)
            (jm_setLayout_1 (jm_getContentPane_0 this) (GridLayout.jnew_2 5 2))
            (jm_add_1 (jm_getContentPane_0 this) (JLabel.jnew_1 "Please enter"))
            (jm_add_1 (jm_getContentPane_0 this) (JLabel.jnew_1 " the size."))
            (jm_add_1 (jm_getContentPane_0 this) (JLabel.jnew_1 "Name:"))
            (jm_add_1 (jm_getContentPane_0 this) (JR.lexicalField this 'f_nameJTextField))
            (jm_add_1 (jm_getContentPane_0 this) (JLabel.jnew_1 "X: "))
            (jm_add_1 (jm_getContentPane_0 this) (JR.lexicalField this 'f_xSizeJTextField))
            (jm_add_1 (jm_getContentPane_0 this) (JLabel.jnew_1 "Y: "))
            (jm_add_1 (jm_getContentPane_0 this) (JR.lexicalField this 'f_ySizeJTextField))
            (jm_add_1 (jm_getContentPane_0 this) l_submitButton)
            (jm_show_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_disposeNewDialog_0) (cl-defgeneric jm_disposeNewDialog_0 (this)))
(cl-defmethod jm_disposeNewDialog_0 ((this NewWorkAreaJDialog))
  (let (l_canvasWidth l_canvasHeight l_newName l_workAreaJPanel)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_canvasWidth (jm_getText_0 (JR.lexicalField this 'f_xSizeJTextField)))
            (setf l_canvasHeight (jm_getText_0 (JR.lexicalField this 'f_ySizeJTextField)))
            (setf l_newName (jm_getText_0 (JR.lexicalField this 'f_nameJTextField)))
            (if (null l_newName)
                (progn
                (JR.throw (GraphicsException.jnew_3 "No Name" this "disposeNewDialog"))))
            (setf l_workAreaJPanel (WorkAreaJPanel.jnew_4 l_newName (JR.lexicalField this 'f_dimension) (jm_intValue_0 l_canvasWidth) (jm_intValue_0 l_canvasHeight)))
            (jm_setLayout_1 l_workAreaJPanel (GridLayout.jnew_2 1 1))
            (jm_add_1 (JR.lexicalField this 'f_parent) l_workAreaJPanel)
            (jm_dispose_0 this)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_initComponents_0) (cl-defgeneric jm_initComponents_0 (this)))
(cl-defmethod jm_initComponents_0 ((this NewWorkAreaJDialog))
  (let ()
    (cl-block jreturn
        (jm_addWindowListener_1 this (let ((janon (make-instance 'JAnonymous_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_2))) (setf (slot-value janon 'jcallbacks) (vector (lambda (janonSelf l_evt) 
  (let ()
    (cl-block jreturn
                (jm_closeDialog_1 this l_evt)))))) (JR.superInit "WindowAdapter" 0 janon ) janon))
        (jm_pack_0 this))))

    
(unless (fboundp 'jm_closeDialog_1) (cl-defgeneric jm_closeDialog_1 (this p1)))
(cl-defmethod jm_closeDialog_1 ((this NewWorkAreaJDialog) l_evt)
  (let ()
    (cl-block jreturn
        (jm_setVisible_1 this nil)
        (jm_dispose_0 this))))

    
(defun NewWorkAreaJDialog.jm_main_1 (l_args)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_show_0 (NewWorkAreaJDialog.jnew_4 (MyFrame.jnew_0) t (Dimension.jnew_2 100 100) "testing"))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            nil)) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "NewWorkAreaJDialog" "JDialog")


(JR.classPackage "NewWorkAreaJDialog" "org.allbinary.graphics.j2me.dialog")

(defclass JAnonymous_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_1 (ActionListener) ((jcallbacks :initform [])))
(JR.defmethod jm_actionPerformed_1 ((this JAnonymous_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_1) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

(defclass JAnonymous_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_2 (WindowAdapter) ((jcallbacks :initform [])))
(JR.defmethod jm_windowClosing_1 ((this JAnonymous_org_allbinary_graphics_j2me_dialog_NewWorkAreaJDialog_2) l_evt) (funcall (aref (slot-value this 'jcallbacks) 0) this l_evt))

