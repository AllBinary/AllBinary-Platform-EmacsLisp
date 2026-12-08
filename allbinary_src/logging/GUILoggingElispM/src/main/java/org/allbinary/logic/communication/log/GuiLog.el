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
;;;; package org.allbinary.logic.communication.log

(defclass GuiLog (JObject)
  ((f_logFormatUtil :initform nil)
   (f_commonStrings :initform nil)))

(defvar GuiLog.jcell_instance :jnone)
(defun GuiLog.jstatic_instance ()
  (when (eq GuiLog.jcell_instance :jnone) (setq GuiLog.jcell_instance nil) (setq GuiLog.jcell_instance (GuiLog.jnew_0)))
  GuiLog.jcell_instance)
(defun GuiLog.jset_instance (value) (setq GuiLog.jcell_instance value))
(gv-define-simple-setter GuiLog.jstatic_instance GuiLog.jset_instance)

    
(defun GuiLog.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GuiLog.jstatic_instance)))))

    
(defun GuiLog.jnew_0 ()
  (let ((this (make-instance 'GuiLog)))
    (GuiLog.jinit_0 this)
    this))

(defun GuiLog.jinit_0 (this)
    (setf (slot-value this 'f_logFormatUtil) (LogFormatUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_showDialog_1) (cl-defgeneric jm_showDialog_1 (this p1)))
(cl-defmethod jm_showDialog_1 ((this GuiLog) l_msg)
  (let (l_error l_size l_x l_y)
    (cl-block jreturn
        (setf l_error (JDialog.jnew_0))
        (setf l_size (JR.i32 (* (length l_msg) 9)))
        (setf l_x l_size)
        (if (> l_x 550)
            (progn
            (setf l_x 550)))
        (jm_setLayout_1 (jm_getContentPane_0 l_error) (GridLayout.jnew_2 1 1))
        (if (> l_size 255)
            (progn
            (setf l_y 550)
            (jm_setSize_2 l_error l_x l_y)
            (jm_add_1 (jm_getContentPane_0 l_error) (JScrollPane.jnew_1 (JTextArea.jnew_1 l_msg))))
            (if (> l_size 0)
            (progn
            (setf l_y 50)
            (jm_setSize_2 l_error l_x l_y)
            (jm_add_1 (jm_getContentPane_0 l_error) (JScrollPane.jnew_1 (JLabel.jnew_1 l_msg))))))
        (jm_show_0 l_error))))

    
(JR.defmethod jm_put_3 ((this GuiLog) l_specialMessage l_anyType l_functionName)
  (JR.overload (list
    (list (lambda ( l_specialMessage l_anyType l_functionName) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_put_4 this l_specialMessage l_anyType l_functionName nil))))) (list "S" "L:Any" "S"))
    (list (lambda ( l_specialMessage l_className l_functionName) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_put_4 this l_specialMessage l_className l_functionName nil))))) (list "S" "S" "S"))) l_specialMessage l_anyType l_functionName))

    
(JR.defmethod jm_put_4 ((this GuiLog) l_specialMessage l_anyType l_functionName l_exception)
  (JR.overload (list
    (list (lambda ( l_specialMessage l_anyType l_functionName l_exception) 
  (let (l_data)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_data (jm_get_4 (JR.lexicalField this 'f_logFormatUtil) l_specialMessage (JR.className l_anyType) l_functionName l_exception))
            (jm_showDialog_1 this l_data)
            (JR.println l_data)
            (cl-return-from jreturn l_data)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "put" l_e)
            (cl-return-from jreturn "Logging Error"))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "S" "L:Any" "S" "L:Exception"))
    (list (lambda ( l_specialMessage l_className l_functionName l_exception) 
  (let (l_data)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_data (jm_get_4 (JR.lexicalField this 'f_logFormatUtil) l_specialMessage l_className l_functionName l_exception))
            (jm_showDialog_1 this l_data)
            (JR.println l_data)
            (cl-return-from jreturn l_data)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putOE_4 (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "put" l_e)
            (cl-return-from jreturn "Logging Error"))) (t (signal (car jcaught) (cdr jcaught))))))))) (list "S" "S" "S" "L:Exception"))) l_specialMessage l_anyType l_functionName l_exception))

    
    

(JR.classPackage "GuiLog" "org.allbinary.logic.communication.log")

