;;; -*- lexical-binding: t; -*-
;;;; 
;;;; AllBinary Open License Version 1 
;;;; Copyright (c) 2002 AllBinary 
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
;;;; package org.allbinary.graphics.displayable.screen

(defclass CommandForm (Form)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_repaintProcessor :initform nil)
   (f_commandStack :initform nil)))

(JR.registerInterfaces (quote CommandForm) (quote (MyCommandInterface MenuListener )))

(defvar CommandForm.jcell_NULL_COMMAND_FORM :jnone)
(defun CommandForm.jstatic_NULL_COMMAND_FORM ()
  (when (eq CommandForm.jcell_NULL_COMMAND_FORM :jnone) (setq CommandForm.jcell_NULL_COMMAND_FORM nil) (setq CommandForm.jcell_NULL_COMMAND_FORM (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT)))
  CommandForm.jcell_NULL_COMMAND_FORM)
(defun CommandForm.jset_NULL_COMMAND_FORM (value) (setq CommandForm.jcell_NULL_COMMAND_FORM value))
(gv-define-simple-setter CommandForm.jstatic_NULL_COMMAND_FORM CommandForm.jset_NULL_COMMAND_FORM)

    
(defun CommandForm.jm_getNullCommandForm_0 ()
  (let ()
    (cl-block jreturn
        (if (eq (CommandForm.jstatic_NULL_COMMAND_FORM) (slot-value (NullUtil.jm_getInstance_0) 'f_NULL_OBJECT))
            (progn
            (setf (CommandForm.jstatic_NULL_COMMAND_FORM) (CommandForm.jnew_4 (NullCommandListener.jstatic_NULL_COMMAND_LISTENER) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_BLACK) (slot-value (BasicColorFactory.jm_getInstance_0) 'f_WHITE)))))
        (cl-return-from jreturn (CommandForm.jstatic_NULL_COMMAND_FORM)))))

    
(defun CommandForm.jnew_4 (l_commandListener l_formTitle l_backgrounBasicColor l_foregroundBasicColor)
  (let ((this (make-instance 'CommandForm)))
    (CommandForm.jinit_4 this l_commandListener l_formTitle l_backgrounBasicColor l_foregroundBasicColor)
    this))

(defun CommandForm.jinit_4 (this l_commandListener l_formTitle l_backgrounBasicColor l_foregroundBasicColor)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "Form" 1 this l_formTitle)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_repaintProcessor) (jm_create_1 (ScreenRepaintProcessorFactory.jm_getInstance_0) this))
     nil)
        (setf (JR.lexicalField this 'f_commandStack) (jm_createStack_0 (StdUtil.jm_getInstance_0)))
        (condition-case jcaught (progn
            (jm_process_0 (JR.lexicalField this 'f_repaintProcessor))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_initCommands_1) (cl-defgeneric jm_initCommands_1 (this p1)))
(cl-defmethod jm_initCommands_1 ((this CommandForm) l_cmdListener)
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_open_0) (cl-defgeneric jm_open_0 (this)))
(cl-defmethod jm_open_0 ((this CommandForm))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this "open"))))

    
(unless (fboundp 'jm_close_0) (cl-defgeneric jm_close_0 (this)))
(cl-defmethod jm_close_0 ((this CommandForm))
  (let ()
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CLOSE)))))

    
(unless (fboundp 'jm_update_0) (cl-defgeneric jm_update_0 (this)))
(cl-defmethod jm_update_0 ((this CommandForm))
  (let ()
    (cl-block jreturn
        (jm_process_0 (JR.lexicalField this 'f_repaintProcessor)))))

    
(unless (fboundp 'jm_getSourceId_0) (cl-defgeneric jm_getSourceId_0 (this)))
(cl-defmethod jm_getSourceId_0 ((this CommandForm))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_addCommand_1) (cl-defgeneric jm_addCommand_1 (this p1)))
(cl-defmethod jm_addCommand_1 ((this CommandForm) l_command)
  (let ()
    (cl-block jreturn
        (jm_push_1 (JR.lexicalField this 'f_commandStack) l_command)
        (JR.superCall (quote Form) (function jm_addCommand_1) this l_command))))

    
(unless (fboundp 'jm_removeAllCommands_0) (cl-defgeneric jm_removeAllCommands_0 (this)))
(cl-defmethod jm_removeAllCommands_0 ((this CommandForm))
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_commandStack)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (JR.superCall (quote Form) (function jm_removeCommand_1) this (jm_pop_0 (JR.lexicalField this 'f_commandStack))))
                (setf l_index (JR.i32 (+ l_index 1)))))))))
(JR.inheritStatics "CommandForm" "Form")
(JR.inheritStatics "CommandForm" "MyCommandInterface")
(JR.inheritStatics "CommandForm" "MenuListener")


(JR.classPackage "CommandForm" "org.allbinary.graphics.displayable.screen")

