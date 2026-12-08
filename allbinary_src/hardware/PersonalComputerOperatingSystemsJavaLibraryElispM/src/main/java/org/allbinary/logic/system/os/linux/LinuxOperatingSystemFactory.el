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
;;;; package org.allbinary.logic.system.os.linux

(defclass LinuxOperatingSystemFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar LinuxOperatingSystemFactory.jcell_instance :jnone)
(defun LinuxOperatingSystemFactory.jstatic_instance ()
  (when (eq LinuxOperatingSystemFactory.jcell_instance :jnone) (setq LinuxOperatingSystemFactory.jcell_instance nil) (setq LinuxOperatingSystemFactory.jcell_instance (LinuxOperatingSystemFactory.jnew_0)))
  LinuxOperatingSystemFactory.jcell_instance)
(defun LinuxOperatingSystemFactory.jset_instance (value) (setq LinuxOperatingSystemFactory.jcell_instance value))
(gv-define-simple-setter LinuxOperatingSystemFactory.jstatic_instance LinuxOperatingSystemFactory.jset_instance)

    
(defun LinuxOperatingSystemFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (LinuxOperatingSystemFactory.jstatic_instance)))))

    
(defun LinuxOperatingSystemFactory.jnew_0 ()
  (let ((this (make-instance 'LinuxOperatingSystemFactory)))
    (LinuxOperatingSystemFactory.jinit_0 this)
    this))

(defun LinuxOperatingSystemFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getOperatingSystemInstance_0) (cl-defgeneric jm_getOperatingSystemInstance_0 (this)))
(cl-defmethod jm_getOperatingSystemInstance_0 ((this LinuxOperatingSystemFactory))
  (let (l_operatingSystems l_osName l_operatingSystemInterface l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_operatingSystems (OperatingSystems.jm_getInstance_0))
            (setf l_osName (jm_getName_0 (SystemProperties.jm_getInstance_0)))
            (setf l_operatingSystemInterface nil)
            (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_LINUX)) 0)
                (progn
                (setf l_operatingSystemInterface (LinuxOS.jnew_0)))
                (progn
                (if (jm_isUnknownSpecificOSAllowed_0 l_operatingSystems)
                    (progn
                    (setf l_operatingSystemInterface (LinuxOS.jnew_0)))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "Specific Linux OS Not Supported: " l_osName)))))))
            (cl-return-from jreturn l_operatingSystemInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_FACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LinuxOperatingSystemFactory" "org.allbinary.logic.system.os.linux")

