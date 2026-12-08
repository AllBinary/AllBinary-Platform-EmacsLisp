;;; -*- lexical-binding: t; -*-
;;;;
;;;; AllBinary Open License Version 1
;;;; Copyright (c) 2022 AllBinary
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

(defclass WebCommandProcessor (JObject)
  ((f_logUtil :initform nil)
   (f_aboutCommandProcessor :initform nil)
   (f_WEB_VIEW_ACTIVITY :initform nil)
   (f_list :initform nil)))

(defvar WebCommandProcessor.jcell_instance :jnone)
(defun WebCommandProcessor.jstatic_instance ()
  (when (eq WebCommandProcessor.jcell_instance :jnone) (setq WebCommandProcessor.jcell_instance nil) (setq WebCommandProcessor.jcell_instance (WebCommandProcessor.jnew_0)))
  WebCommandProcessor.jcell_instance)
(defun WebCommandProcessor.jset_instance (value) (setq WebCommandProcessor.jcell_instance value))
(gv-define-simple-setter WebCommandProcessor.jstatic_instance WebCommandProcessor.jset_instance)

(defun WebCommandProcessor.jnew_0 ()
  (let ((this (make-instance 'WebCommandProcessor)))
    (WebCommandProcessor.jinit_0 this)
    this))

(defun WebCommandProcessor.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_aboutCommandProcessor) (AboutCommandProcessor.jm_getInstance_0))
    (setf (slot-value this 'f_WEB_VIEW_ACTIVITY) "org.allbinary.android.activity.WebViewActivity")
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(defun WebCommandProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WebCommandProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this WebCommandProcessor) l_midletCommandListener l_command l_canvas)
  (let (l_context l_intent l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_context (jm_getContext_0 (JR.lexicalField this 'f_aboutCommandProcessor)))
            (setf l_intent (Intent.jnew_2 l_context (jm_loadClass_1 (jm_getClassClassLoader_1 (TsUtil.jm_getInstance_0) this) (JR.lexicalField this 'f_WEB_VIEW_ACTIVITY))))
            (jm_putExtra_2 l_intent (slot-value (JR.lexicalField this 'f_aboutCommandProcessor) 'f_URL) (jm_removeAt_1 (JR.lexicalField this 'f_list) 0))
            (jm_setFlags_1 l_intent (Intent.jstatic_FLAG_ACTIVITY_NEW_TASK))
            (jm_startActivity_1 l_context l_intent)) (error (cond
 ((JR.catchMatches jcaught (quote (ClassNotFoundException ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this "process" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "WebCommandProcessor" "org.allbinary.graphics.displayable.screen")

