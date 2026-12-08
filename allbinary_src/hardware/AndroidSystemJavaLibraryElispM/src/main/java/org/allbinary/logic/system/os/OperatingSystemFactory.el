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
;;;; package org.allbinary.logic.system.os

(defclass OperatingSystemFactory (JObject)
  ((f_logUtil :initform nil)
   (f_genericOperatingSystem :initform nil)
   (f_hasDetected :initform nil)))

(defvar OperatingSystemFactory.jcell_instance :jnone)
(defun OperatingSystemFactory.jstatic_instance ()
  (when (eq OperatingSystemFactory.jcell_instance :jnone) (setq OperatingSystemFactory.jcell_instance nil) (setq OperatingSystemFactory.jcell_instance (OperatingSystemFactory.jnew_0)))
  OperatingSystemFactory.jcell_instance)
(defun OperatingSystemFactory.jset_instance (value) (setq OperatingSystemFactory.jcell_instance value))
(gv-define-simple-setter OperatingSystemFactory.jstatic_instance OperatingSystemFactory.jset_instance)

    
(defun OperatingSystemFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OperatingSystemFactory.jstatic_instance)))))

    
(defun OperatingSystemFactory.jnew_0 ()
  (let ((this (make-instance 'OperatingSystemFactory)))
    (OperatingSystemFactory.jinit_0 this)
    this))

(defun OperatingSystemFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_genericOperatingSystem) (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))
    (setf (slot-value this 'f_hasDetected) nil)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getOperatingSystemInstance_0) (cl-defgeneric jm_getOperatingSystemInstance_0 (this)))
(cl-defmethod jm_getOperatingSystemInstance_0 ((this OperatingSystemFactory))
  (let (l_commonStrings l_systemProperties l_osName)
    (cl-block jreturn
        (setf l_commonStrings (CommonStrings.jm_getInstance_0))
        (condition-case jcaught (progn
            (setf l_systemProperties (SystemProperties.jm_getInstance_0))
            (setf l_osName (jm_getName_0 l_systemProperties))
            (if (not (JR.lexicalField this 'f_hasDetected))
                (progn
                (setf (JR.lexicalField this 'f_hasDetected) t)
                (if (>= (JR.indexOf l_osName (slot-value (OperatingSystems.jm_getInstance_0) 'f_ANDROID)) 0)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Found a Android OS" this (slot-value l_commonStrings 'f_GET_INSTANCE))
                    (setf (JR.lexicalField this 'f_genericOperatingSystem) (jm_getOperatingSystemInstance_0 (AndroidOperatingSystemFactory.jm_getInstance_0)))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Operating System Info: ") (jm_toString_0 (JR.lexicalField this 'f_genericOperatingSystem)))) this (slot-value l_commonStrings 'f_GET_INSTANCE)))
                    (if (>= (JR.indexOf l_osName (slot-value (OperatingSystems.jm_getInstance_0) 'f_HARMONY)) 0)
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Found a Harmony OS" this (slot-value l_commonStrings 'f_GET_INSTANCE))
                    (setf (JR.lexicalField this 'f_genericOperatingSystem) (jm_getOperatingSystemInstance_0 (AndroidOperatingSystemFactory.jm_getInstance_0)))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Operating System Info: ") (jm_toString_0 (JR.lexicalField this 'f_genericOperatingSystem)))) this (slot-value l_commonStrings 'f_GET_INSTANCE)))
                    (progn
                    (JR.throw (JR.newException "Exception" (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "OS Not Supported: ") l_osName)))))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf (JR.lexicalField this 'f_genericOperatingSystem) (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_genericOperatingSystem)))))


(JR.classPackage "OperatingSystemFactory" "org.allbinary.logic.system.os")

