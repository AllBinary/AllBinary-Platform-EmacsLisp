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
;;;; package org.allbinary.logic.system.hardware.windows

(defclass WindowsHardware (JObject)
  ((f_componentInterfaceVector :initform nil)
   (f_videoInterfaceVector :initform nil)
   (f_hardDriveControllerInterfaceVector :initform nil)
   (f_cpuInterfaceVector :initform nil)
   (f_usbInterfaceVector :initform nil)
   (f_ethernetInterfaceVector :initform nil)
   (f_multimediaInterfaceVector :initform nil)
   (f_fireWireInterfaceVector :initform nil)
   (f_bridgeInterfaceVector :initform nil)
   (f_hardDriveInterfaceVector :initform nil)
   (f_macInterfaceVector :initform nil)
   (f_monitorInterfaceVector :initform nil)
   (f_NAME :initform nil)
   (f_MINHARDWARE :initform 0)
   (f_componentFactory :initform nil)))

(JR.registerInterfaces (quote WindowsHardware) (quote (HardwareInterface )))

    
(defun WindowsHardware.jnew_0 ()
  (let ((this (make-instance 'WindowsHardware)))
    (WindowsHardware.jinit_0 this)
    this))

(defun WindowsHardware.jinit_0 (this)
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_NAME) "Windows Hardware Profile")
    (setf (slot-value this 'f_MINHARDWARE) 0)
    (setf (slot-value this 'f_componentFactory) (ComponentFactory.jm_getInstance_0))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (JR.lexicalField this 'f_componentInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_videoInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_hardDriveControllerInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_cpuInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_usbInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_ethernetInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_multimediaInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_fireWireInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_bridgeInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_hardDriveInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_macInterfaceVector) (BasicArrayListD.jnew_0))
            (setf (JR.lexicalField this 'f_monitorInterfaceVector) (BasicArrayListD.jnew_0))
            (if (< (jm_size_0 (JR.lexicalField this 'f_componentInterfaceVector)) (JR.lexicalField this 'f_MINHARDWARE))
                (progn
                (JR.throw (JR.newException "Exception" "Not Enough Data For A Valid License On Windows"))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))))
  this)

    
(unless (fboundp 'jm_getComponentType_1) (cl-defgeneric jm_getComponentType_1 (this p1)))
(cl-defmethod jm_getComponentType_1 ((this WindowsHardware) l_component)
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
            (progn
            (cl-return-from jreturn nil))))))))))))

    
(unless (fboundp 'jm_getMultimedia_1) (cl-defgeneric jm_getMultimedia_1 (this p1)))
(cl-defmethod jm_getMultimedia_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_multimediaInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getBridge_1) (cl-defgeneric jm_getBridge_1 (this p1)))
(cl-defmethod jm_getBridge_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_bridgeInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getCpu_1) (cl-defgeneric jm_getCpu_1 (this p1)))
(cl-defmethod jm_getCpu_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getEthernet_1) (cl-defgeneric jm_getEthernet_1 (this p1)))
(cl-defmethod jm_getEthernet_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_ethernetInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getFireWire_1) (cl-defgeneric jm_getFireWire_1 (this p1)))
(cl-defmethod jm_getFireWire_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_fireWireInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getHardDriveController_1) (cl-defgeneric jm_getHardDriveController_1 (this p1)))
(cl-defmethod jm_getHardDriveController_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hardDriveControllerInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getHardDrive_1) (cl-defgeneric jm_getHardDrive_1 (this p1)))
(cl-defmethod jm_getHardDrive_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hardDriveInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getMachineAccessControlAddress_1) (cl-defgeneric jm_getMachineAccessControlAddress_1 (this p1)))
(cl-defmethod jm_getMachineAccessControlAddress_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_macInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getMonitor_1) (cl-defgeneric jm_getMonitor_1 (this p1)))
(cl-defmethod jm_getMonitor_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_monitorInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getUsb_1) (cl-defgeneric jm_getUsb_1 (this p1)))
(cl-defmethod jm_getUsb_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_usbInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getVideo_1) (cl-defgeneric jm_getVideo_1 (this p1)))
(cl-defmethod jm_getVideo_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_videoInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getComponent_1) (cl-defgeneric jm_getComponent_1 (this p1)))
(cl-defmethod jm_getComponent_1 ((this WindowsHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_componentInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this WindowsHardware))
  (let (l_hardwareBuffer l_size l_componentInterface l_index)
    (cl-block jreturn
        (setf l_hardwareBuffer (StringMaker.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_componentInterfaceVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_componentInterface (jm_get_1 (JR.lexicalField this 'f_componentInterfaceVector) l_index))
            (jm_append_1 l_hardwareBuffer (jm_toString_0 l_componentInterface))
            (jm_append_1 l_hardwareBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_hardwareBuffer)))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this WindowsHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_difference_1) (cl-defgeneric jm_difference_1 (this p1)))
(cl-defmethod jm_difference_1 ((this WindowsHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))
(JR.inheritStatics "WindowsHardware" "HardwareInterface")


(JR.classPackage "WindowsHardware" "org.allbinary.logic.system.hardware.windows")

