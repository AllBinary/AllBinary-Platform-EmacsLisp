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
;;;; package org.allbinary.logic.system.os.windows

(defclass WindowsOperatingSystemFactory (JObject)
  ((f_logUtil :initform nil)))

(defvar WindowsOperatingSystemFactory.jcell_instance :jnone)
(defun WindowsOperatingSystemFactory.jstatic_instance ()
  (when (eq WindowsOperatingSystemFactory.jcell_instance :jnone) (setq WindowsOperatingSystemFactory.jcell_instance nil) (setq WindowsOperatingSystemFactory.jcell_instance (WindowsOperatingSystemFactory.jnew_0)))
  WindowsOperatingSystemFactory.jcell_instance)
(defun WindowsOperatingSystemFactory.jset_instance (value) (setq WindowsOperatingSystemFactory.jcell_instance value))
(gv-define-simple-setter WindowsOperatingSystemFactory.jstatic_instance WindowsOperatingSystemFactory.jset_instance)

    
(defun WindowsOperatingSystemFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (WindowsOperatingSystemFactory.jstatic_instance)))))

    
(defun WindowsOperatingSystemFactory.jnew_0 ()
  (let ((this (make-instance 'WindowsOperatingSystemFactory)))
    (WindowsOperatingSystemFactory.jinit_0 this)
    this))

(defun WindowsOperatingSystemFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getOperatingSystemInstance_0) (cl-defgeneric jm_getOperatingSystemInstance_0 (this)))
(cl-defmethod jm_getOperatingSystemInstance_0 ((this WindowsOperatingSystemFactory))
  (let (l_operatingSystems l_osName l_operatingSystemInterface l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_operatingSystems (OperatingSystems.jm_getInstance_0))
            (setf l_osName (jm_getName_0 (SystemProperties.jm_getInstance_0)))
            (setf l_operatingSystemInterface nil)
            (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_WINDOWS_NT)) 0)
                (progn
                (setf l_operatingSystemInterface (WindowsOS.jnew_0)))
                (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_WINDOWS_10)) 0)
                (progn
                (setf l_operatingSystemInterface (WindowsOS.jnew_0)))
                (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_WINDOWS_11)) 0)
                (progn
                (setf l_operatingSystemInterface (WindowsOS.jnew_0)))
                (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_WINDOWS2000)) 0)
                (progn
                (setf l_operatingSystemInterface (WindowsOS.jnew_0)))
                (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_WINDOWS_XP)) 0)
                (progn
                (setf l_operatingSystemInterface (WindowsOS.jnew_0)))
                (if (= (JR.compareTo l_osName (slot-value l_operatingSystems 'f_WINDOWS_VISTA)) 0)
                (progn
                (setf l_operatingSystemInterface (WindowsOS.jnew_0)))
                (progn
                (if (jm_isUnknownSpecificOSAllowed_0 l_operatingSystems)
                    (progn
                    (setf l_operatingSystemInterface (WindowsOS.jnew_0)))
                    (progn
                    (JR.throw (JR.newException "Exception" (JR.concat "Specific Windows OS Not Supported: " l_osName))))))))))))
            (cl-return-from jreturn l_operatingSystemInterface)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_FACTORYERROR))
                (progn
                (setf l_commonStrings (CommonStrings.jm_getInstance_0))
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn (NoOperatingSystem.jstatic_NO_OPERATING_SYSTEM)))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "WindowsOperatingSystemFactory" "org.allbinary.logic.system.os.windows")

