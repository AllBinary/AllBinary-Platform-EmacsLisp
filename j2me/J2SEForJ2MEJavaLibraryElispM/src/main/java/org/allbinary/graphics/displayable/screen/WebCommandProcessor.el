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
    (setf (slot-value this 'f_list) (BasicArrayListD.jnew_0))
  this)

    
(defun WebCommandProcessor.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WebCommandProcessor.jstatic_instance)))))

    
(unless (fboundp 'jm_process_3) (cl-defgeneric jm_process_3 (this p1 p2 p3)))
(cl-defmethod jm_process_3 ((this WebCommandProcessor) l_midletCommandListener l_command l_canvas)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (and (Desktop.jm_isDesktopSupported_0) (jm_isSupported_1 (Desktop.jm_getDesktop_0) (slot-value (Desktop.jstatic_Action) 'f_BROWSE)))
                (progn
                (jm_browse_1 (Desktop.jm_getDesktop_0) (URI.jnew_1 (jm_removeAt_1 (JR.lexicalField this 'f_list) 0)))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_PROCESS) l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "WebCommandProcessor" "org.allbinary.graphics.displayable.screen")

