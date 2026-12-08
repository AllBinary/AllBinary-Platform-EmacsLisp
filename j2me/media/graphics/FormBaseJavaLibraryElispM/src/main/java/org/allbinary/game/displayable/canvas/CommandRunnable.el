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
;;;; package org.allbinary.game.displayable.canvas

(defclass CommandRunnable (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_commandFormInputProcessor :initform nil)
   (f_command :initform nil)))

(JR.registerInterfaces (quote CommandRunnable) (quote (Runnable )))

    
(defun CommandRunnable.jnew_2 (l_commandFormInputProcessor l_command)
  (let ((this (make-instance 'CommandRunnable)))
    (CommandRunnable.jinit_2 this l_commandFormInputProcessor l_command)
    this))

(defun CommandRunnable.jinit_2 (this l_commandFormInputProcessor l_command)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_commandFormInputProcessor) l_commandFormInputProcessor)
        (setf (JR.lexicalField this 'f_command) l_command)))
  this)

    
(unless (fboundp 'jm_run_0) (cl-defgeneric jm_run_0 (this)))
(cl-defmethod jm_run_0 ((this CommandRunnable))
  (let (l_canvas l_commandListener)
    (cl-block jreturn
        (condition-case jcaught (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_START_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))
            (setf l_canvas (jm_getCanvas_0 (JR.lexicalField this 'f_commandFormInputProcessor)))
            (setf l_commandListener (jm_getCustomCommandListener_0 l_canvas))
            (jm_commandAction_2 l_commandListener (JR.lexicalField this 'f_command) l_canvas)
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_END_RUNNABLE) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_RUN) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "CommandRunnable" "Runnable")


(JR.classPackage "CommandRunnable" "org.allbinary.game.displayable.canvas")

