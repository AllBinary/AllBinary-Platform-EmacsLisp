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

(defclass LinuxHardware (JObject)
  ())

(JR.registerInterfaces (quote LinuxHardware) (quote (HardwareInterface )))

    
(defun LinuxHardware.jnew_0 ()
  (let ((this (make-instance 'LinuxHardware)))
    (LinuxHardware.jinit_0 this)
    this))

(defun LinuxHardware.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_getMultimedia_1) (cl-defgeneric jm_getMultimedia_1 (this p1)))
(cl-defmethod jm_getMultimedia_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getBridge_1) (cl-defgeneric jm_getBridge_1 (this p1)))
(cl-defmethod jm_getBridge_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getCpu_1) (cl-defgeneric jm_getCpu_1 (this p1)))
(cl-defmethod jm_getCpu_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getEthernet_1) (cl-defgeneric jm_getEthernet_1 (this p1)))
(cl-defmethod jm_getEthernet_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getFireWire_1) (cl-defgeneric jm_getFireWire_1 (this p1)))
(cl-defmethod jm_getFireWire_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHardDriveController_1) (cl-defgeneric jm_getHardDriveController_1 (this p1)))
(cl-defmethod jm_getHardDriveController_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getHardDrive_1) (cl-defgeneric jm_getHardDrive_1 (this p1)))
(cl-defmethod jm_getHardDrive_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMachineAccessControlAddress_1) (cl-defgeneric jm_getMachineAccessControlAddress_1 (this p1)))
(cl-defmethod jm_getMachineAccessControlAddress_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getMonitor_1) (cl-defgeneric jm_getMonitor_1 (this p1)))
(cl-defmethod jm_getMonitor_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getUsb_1) (cl-defgeneric jm_getUsb_1 (this p1)))
(cl-defmethod jm_getUsb_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getVideo_1) (cl-defgeneric jm_getVideo_1 (this p1)))
(cl-defmethod jm_getVideo_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getComponent_1) (cl-defgeneric jm_getComponent_1 (this p1)))
(cl-defmethod jm_getComponent_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LinuxHardware))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this LinuxHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_difference_1) (cl-defgeneric jm_difference_1 (this p1)))
(cl-defmethod jm_difference_1 ((this LinuxHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))

    
(unless (fboundp 'jm_isNextHardware_1) (cl-defgeneric jm_isNextHardware_1 (this p1)))
(cl-defmethod jm_isNextHardware_1 ((this LinuxHardware) l_nextLine)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "LinuxHardware" "HardwareInterface")


(JR.classPackage "LinuxHardware" "org.allbinary.logic.system.hardware.linux")

