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
;;;; package org.allbinary.logic.system.hardware

(defclass SystemHardwareFactory (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_hardwareInterface :initform nil)))

(defvar SystemHardwareFactory.jcell_instance :jnone)
(defun SystemHardwareFactory.jstatic_instance ()
  (when (eq SystemHardwareFactory.jcell_instance :jnone) (setq SystemHardwareFactory.jcell_instance nil) (setq SystemHardwareFactory.jcell_instance (SystemHardwareFactory.jnew_0)))
  SystemHardwareFactory.jcell_instance)
(defun SystemHardwareFactory.jset_instance (value) (setq SystemHardwareFactory.jcell_instance value))
(gv-define-simple-setter SystemHardwareFactory.jstatic_instance SystemHardwareFactory.jset_instance)

    
(defun SystemHardwareFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (SystemHardwareFactory.jstatic_instance)))))

    
(defun SystemHardwareFactory.jnew_0 ()
  (let ((this (make-instance 'SystemHardwareFactory)))
    (SystemHardwareFactory.jinit_0 this)
    this))

(defun SystemHardwareFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_hardwareInterface) (NoHardware.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_1) (cl-defgeneric jm_getInstance_1 (this p1)))
(cl-defmethod jm_getInstance_1 ((this SystemHardwareFactory) l_operatingSystemInterface)
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (eq (JR.lexicalField this 'f_hardwareInterface) (NoHardware.jm_getInstance_0))
                (progn
                (setf (JR.lexicalField this 'f_hardwareInterface) (jm_getInstance_1 (HardwareFactory.jm_getInstance_0) l_operatingSystemInterface))))
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Found Hardware" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e))) (t (signal (car jcaught) (cdr jcaught))))))
        (cl-return-from jreturn (JR.lexicalField this 'f_hardwareInterface)))))

    
(defun SystemHardwareFactory.jm_static_toString_0 ()
  (let (l_systemHardwareFactory l_osBuffer)
    (cl-block jreturn
        (setf l_systemHardwareFactory (SystemHardwareFactory.jm_getInstance_0))
        (setf l_osBuffer (StringMaker.jnew_0))
        (jm_append_1 l_osBuffer (JR.unescape "Hardware Info: \\n"))
        (if (not (null (slot-value l_systemHardwareFactory 'f_hardwareInterface)))
            (progn
            (jm_append_1 l_osBuffer (JR.toString (slot-value l_systemHardwareFactory 'f_hardwareInterface))))
            (progn
            (jm_append_1 l_osBuffer (slot-value (StringUtil.jm_getInstance_0) 'f_NULL_STRING))))
        (cl-return-from jreturn (jm_toString_0 l_osBuffer)))))


(JR.classPackage "SystemHardwareFactory" "org.allbinary.logic.system.hardware")

