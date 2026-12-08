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
;;;; package org.allbinary.midlet

;AndroidToJ2ME
(defclass ProgressMidlet (AllBinaryMidlet)
  ((f_abeClientInformation :initform nil)))

    
(defun ProgressMidlet.jnew_1 (l_clientInformationFactory)
  (let ((this (make-instance 'ProgressMidlet)))
    (ProgressMidlet.jinit_1 this l_clientInformationFactory)
    this))

(defun ProgressMidlet.jinit_1 (this l_clientInformationFactory)
  (JR.superInit "AllBinaryMidlet" 0 this)
    
  (let ()
    (cl-block jreturn
        (jm_init_2 (Globals.jm_getInstance_0) (jm_getClassClassLoader_1 (TsUtil.jm_getInstance_0) this) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (jm_preInit_0 this)
        (setf (JR.lexicalField this 'f_abeClientInformation) (jm_getInstance_0 l_clientInformationFactory))))
  this)

    
(unless (fboundp 'jm_preInit_0) (cl-defgeneric jm_preInit_0 (this)))
(cl-defmethod jm_preInit_0 ((this ProgressMidlet))
  (let ()
    (cl-block jreturn nil)))

    
(unless (fboundp 'jm_exitProgress_1) (cl-defgeneric jm_exitProgress_1 (this p1)))
(cl-defmethod jm_exitProgress_1 ((this ProgressMidlet) l_isProgress)
  (let (l_processor l_primaryThreadPool l_runnable)
    (cl-block jreturn
        (setf l_processor (jm_getExitInstance_1 (MidletExitProcessorFactory.jm_getInstance_0) this))
        (condition-case jcaught (progn
            (setf l_primaryThreadPool (PrimaryThreadPool.jm_getInstance_0))
            (setf l_runnable (ExitRunnable.jnew_3 this l_processor l_isProgress))
            (jm_runTask_1 l_primaryThreadPool l_runnable)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "exit" l_e)
            (condition-case jcaught (progn
                (jm_process_0 l_processor)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e2 (JR.caught jcaught)))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "exit" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))) (t (signal (car jcaught) (cdr jcaught)))))))))
(JR.inheritStatics "ProgressMidlet" "AllBinaryMidlet")


(JR.classPackage "ProgressMidlet" "org.allbinary.midlet")

