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
;;;; package org.allbinary.logic.system.hardware.linux

(defclass PCComponentFactory (JObject)
  ((f_logUtil :initform nil)
   (f_componentFactory :initform nil)))

(defvar PCComponentFactory.jcell_instance :jnone)
(defun PCComponentFactory.jstatic_instance ()
  (when (eq PCComponentFactory.jcell_instance :jnone) (setq PCComponentFactory.jcell_instance nil) (setq PCComponentFactory.jcell_instance (PCComponentFactory.jnew_0)))
  PCComponentFactory.jcell_instance)
(defun PCComponentFactory.jset_instance (value) (setq PCComponentFactory.jcell_instance value))
(gv-define-simple-setter PCComponentFactory.jstatic_instance PCComponentFactory.jset_instance)

    
(defun PCComponentFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (PCComponentFactory.jstatic_instance)))))

    
(defun PCComponentFactory.jnew_0 ()
  (let ((this (make-instance 'PCComponentFactory)))
    (PCComponentFactory.jinit_0 this)
    this))

(defun PCComponentFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_componentFactory) (ComponentFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getInstance_2) (cl-defgeneric jm_getInstance_2 (this p1 p2)))
(cl-defmethod jm_getInstance_2 ((this PCComponentFactory) l_component l_componentData)
  (let (l_commonStrings)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (not (null l_component))
                (progn
                (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_ETHERNET))) 0)
                    (progn
                    (cl-return-from jreturn (Ethernet.jnew_1 l_componentData)))
                    (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_BRIDGE))) 0)
                    (progn
                    (cl-return-from jreturn (Bridge.jnew_1 l_componentData)))
                    (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_IDE))) 0)
                    (progn
                    (cl-return-from jreturn (HardDriveController.jnew_1 l_componentData)))
                    (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_MULTIMEDIA))) 0)
                    (progn
                    (cl-return-from jreturn (Media.jnew_1 l_componentData)))
                    (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_SCSI))) 0)
                    (progn
                    (cl-return-from jreturn (HardDriveController.jnew_1 l_componentData)))
                    (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_USB))) 0)
                    (progn
                    (cl-return-from jreturn (Usb.jnew_1 l_componentData)))
                    (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_VGA))) 0)
                    (progn
                    (cl-return-from jreturn (Video.jnew_1 l_componentData)))
                    (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_PCI))) 0)
                    (progn
                    (cl-return-from jreturn (PCI.jnew_1 l_componentData)))))))))))))
            (cl-return-from jreturn (Unknown.jnew_1 l_componentData))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (setf l_commonStrings (CommonStrings.jm_getInstance_0))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_FACTORYERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value l_commonStrings 'f_EXCEPTION) this (slot-value l_commonStrings 'f_GET_INSTANCE) l_e)))
            (cl-return-from jreturn (Unknown.jnew_1 (slot-value l_commonStrings 'f_EXCEPTION))))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_getComponentType_1) (cl-defgeneric jm_getComponentType_1 (this p1)))
(cl-defmethod jm_getComponentType_1 ((this PCComponentFactory) l_component)
  (let ()
    (cl-block jreturn
        (if (>= (JR.indexOf l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_ETHERNET))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_ETHERNET))))
            (if (>= (JR.indexOf l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_BRIDGE))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_BRIDGE))))
            (if (>= (JR.indexOf l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_IDE))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_IDE))))
            (if (>= (JR.indexOf l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_MULTIMEDIA))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_MULTIMEDIA))))
            (if (>= (JR.indexOf l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_SCSI))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_SCSI))))
            (if (>= (JR.indexOf l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_USB))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_USB))))
            (if (>= (JR.indexOf l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_VGA))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_VGA))))
            (if (= (JR.compareTo l_component (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_PCI))) 0)
            (progn
            (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_PCI))))))))))))
        (cl-return-from jreturn (JR.toString (slot-value (JR.lexicalField this 'f_componentFactory) 'f_UNKNOWN))))))


(JR.classPackage "PCComponentFactory" "org.allbinary.logic.system.hardware.linux")

