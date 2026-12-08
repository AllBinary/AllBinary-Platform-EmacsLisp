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
;;;; package org.allbinary.logic.system.os.android

(defclass AndroidOperatingSystemFactory (JObject)
  ((f_logUtil :initform nil)
   (f_tsUtil :initform nil)))

(defvar AndroidOperatingSystemFactory.jcell_instance :jnone)
(defun AndroidOperatingSystemFactory.jstatic_instance ()
  (when (eq AndroidOperatingSystemFactory.jcell_instance :jnone) (setq AndroidOperatingSystemFactory.jcell_instance nil) (setq AndroidOperatingSystemFactory.jcell_instance (AndroidOperatingSystemFactory.jnew_0)))
  AndroidOperatingSystemFactory.jcell_instance)
(defun AndroidOperatingSystemFactory.jset_instance (value) (setq AndroidOperatingSystemFactory.jcell_instance value))
(gv-define-simple-setter AndroidOperatingSystemFactory.jstatic_instance AndroidOperatingSystemFactory.jset_instance)

    
(defun AndroidOperatingSystemFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (AndroidOperatingSystemFactory.jstatic_instance)))))

    
(defun AndroidOperatingSystemFactory.jnew_0 ()
  (let ((this (make-instance 'AndroidOperatingSystemFactory)))
    (AndroidOperatingSystemFactory.jinit_0 this)
    this))

(defun AndroidOperatingSystemFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_tsUtil) (TsUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getOperatingSystemInstance_0) (cl-defgeneric jm_getOperatingSystemInstance_0 (this)))
(cl-defmethod jm_getOperatingSystemInstance_0 ((this AndroidOperatingSystemFactory))
  (let (l_GenericOperatingSystem l_systemProperties l_osName l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_GenericOperatingSystem nil)
            (setf l_systemProperties (SystemProperties.jm_getInstance_0))
            (setf l_osName (jm_getName_0 l_systemProperties))
            (if (= (jm_compareTo_2 (JR.lexicalField this 'f_tsUtil) l_osName (slot-value (OperatingSystems.jm_getInstance_0) 'f_ANDROID)) 0)
                (progn
                (setf l_GenericOperatingSystem (AndroidOS.jnew_0)))
                (progn
                (if (jm_isUnknownSpecificOSAllowed_0 (OperatingSystems.jm_getInstance_0))
                    (progn
                    (setf l_GenericOperatingSystem (AndroidOS.jnew_0)))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "Specific Android OS Not Supported: " l_osName)))))))
            (cl-return-from jreturn l_GenericOperatingSystem)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Failed to get OperatingSystem returning NoOperatingSystem" this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)
            (cl-return-from jreturn (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "AndroidOperatingSystemFactory" "org.allbinary.logic.system.os.android")

