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
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_componentInterfaceVector :initform nil)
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
   (f_MINHARDWARE :initform 0)))

(JR.registerInterfaces (quote LinuxHardware) (quote (HardwareInterface )))

(defvar LinuxHardware.jcell_PCIFILE :jnone)
(defun LinuxHardware.jstatic_PCIFILE ()
  (when (eq LinuxHardware.jcell_PCIFILE :jnone) (setq LinuxHardware.jcell_PCIFILE nil) (setq LinuxHardware.jcell_PCIFILE "/proc/pci"))
  LinuxHardware.jcell_PCIFILE)
(defun LinuxHardware.jset_PCIFILE (value) (setq LinuxHardware.jcell_PCIFILE value))
(gv-define-simple-setter LinuxHardware.jstatic_PCIFILE LinuxHardware.jset_PCIFILE)

    
(defun LinuxHardware.jnew_1 (l_path)
  (let ((this (make-instance 'LinuxHardware)))
    (LinuxHardware.jinit_1 this l_path)
    this))

(defun LinuxHardware.jinit_1 (this l_path)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_NAME) "Linux Hardware Profile")
    (setf (slot-value this 'f_MINHARDWARE) 5)
  (let ()
    (cl-block jreturn
        (jm_init_1 this l_path)))
  this)

    
(defun LinuxHardware.jnew_0 ()
  (let ((this (make-instance 'LinuxHardware)))
    (LinuxHardware.jinit_0 this)
    this))

(defun LinuxHardware.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
    
    
    
    
    
    
    
    
    
    
    (setf (slot-value this 'f_NAME) "Linux Hardware Profile")
    (setf (slot-value this 'f_MINHARDWARE) 5)
  (let (l_cpu)
    (cl-block jreturn
        (jm_init_1 this (LinuxHardware.jstatic_PCIFILE))
        (if (< (jm_size_0 (JR.lexicalField this 'f_componentInterfaceVector)) (JR.lexicalField this 'f_MINHARDWARE))
            (progn
            (JR.throw (JR.newException "Exception" "Not Enough Data For A Valid License On Linux"))))
        (setf l_cpu (Cpu.jnew_0))
        (if (not (null l_cpu))
            (progn
            (jm_add_1 (JR.lexicalField this 'f_cpuInterfaceVector) l_cpu)
            (jm_add_1 (JR.lexicalField this 'f_componentInterfaceVector) l_cpu)))
        (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OS))
            (progn
            (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Hardware Data: " (jm_toString_0 this)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this LinuxHardware) l_filePath)
  (let (l_lineNumberReader)
    (cl-block jreturn
        (setf l_lineNumberReader nil)
        (condition-case jcaught (progn
            (jm_init_2 this l_lineNumberReader l_filePath)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OS))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Hardware Data: " (jm_toString_0 this)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this LinuxHardware) l_lineNumberReader l_filePath)
  (let (l_pciFile l_fileVector l_file l_nextLine l_componentData l_componentType l_componentInterface)
    (cl-block jreturn
        (unwind-protect (progn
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
            (setf l_pciFile (FileReader.jnew_1 l_filePath))
            (setf l_lineNumberReader (LineNumberReader.jnew_1 l_pciFile))
            (if (null l_lineNumberReader)
                (progn
                (setf l_fileVector (jm_search_2 (SubDirectory.jm_getInstance_0) l_filePath (AbFile.jm_createAbFile_1 (slot-value (FilePathData.jm_getInstance_0) 'f_PATH_START))))
                (if (not (jm_isEmpty_0 l_fileVector))
                    (progn
                    (setf l_file (jm_get_1 l_fileVector 0))
                    (setf l_lineNumberReader (LineNumberReader.jnew_1 (FileReader.jnew_1 (jm_getPath_0 l_file))))))
                (if (null l_lineNumberReader)
                    (progn
                    (JR.throw (JR.newException "Exception" "No Linux File Data"))))))
            (if (not (null l_lineNumberReader))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OS))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "PCI File Found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
                (setf l_nextLine (jm_readLine_0 l_lineNumberReader))
                (cl-block jbreak (while (not (null l_nextLine))
                        (cl-block jcontinue
                    (if (jm_isNextHardware_1 this l_nextLine)
                        (progn
                        (cl-return-from jbreak)))
                    (setf l_nextLine (jm_readLine_0 l_lineNumberReader)))))
                (cl-block jbreak (while (jm_isNextHardware_1 this l_nextLine)
                        (cl-block jcontinue
                    (setf l_componentData (StringMaker.jnew_0))
                    (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OS))
                        (progn
                        (jm_putF_3 (JR.lexicalField this 'f_logUtil) (JR.concat "Found Hardware Device: " (JR.str (jm_size_0 (JR.lexicalField this 'f_componentInterfaceVector)))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
                    (jm_append_1 l_componentData l_nextLine)
                    (jm_append_1 l_componentData (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
                    (setf l_nextLine (jm_readLine_0 l_lineNumberReader))
                    (setf l_componentType (jm_getComponentType_1 (PCComponentFactory.jm_getInstance_0) l_nextLine))
                    (cl-block jbreak (while t
                            (cl-block jcontinue
                        (jm_append_1 l_componentData l_nextLine)
                        (jm_append_1 l_componentData (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
                        (setf l_nextLine (jm_readLine_0 l_lineNumberReader))
                        (if (or (null l_nextLine) (jm_isNextHardware_1 this l_nextLine))
                            (progn
                            (cl-return-from jbreak))))))
                    (setf l_componentInterface (jm_getInstance_2 (PCComponentFactory.jm_getInstance_0) l_componentType (jm_toString_0 l_componentData)))
                    (if (not (null l_componentInterface))
                        (progn
                        (jm_add_1 (JR.lexicalField this 'f_componentInterfaceVector) l_componentInterface)))))))
                (progn
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OS))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Could not load PCI File" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))))
            (jm_close_0 l_lineNumberReader))
            (progn
            (if (not (null l_lineNumberReader))
                (progn
                (jm_close_0 l_lineNumberReader))))))))

    
(unless (fboundp 'jm_getMultimedia_1) (cl-defgeneric jm_getMultimedia_1 (this p1)))
(cl-defmethod jm_getMultimedia_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_multimediaInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getBridge_1) (cl-defgeneric jm_getBridge_1 (this p1)))
(cl-defmethod jm_getBridge_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_bridgeInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getCpu_1) (cl-defgeneric jm_getCpu_1 (this p1)))
(cl-defmethod jm_getCpu_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getEthernet_1) (cl-defgeneric jm_getEthernet_1 (this p1)))
(cl-defmethod jm_getEthernet_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_ethernetInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getFireWire_1) (cl-defgeneric jm_getFireWire_1 (this p1)))
(cl-defmethod jm_getFireWire_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_fireWireInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getHardDriveController_1) (cl-defgeneric jm_getHardDriveController_1 (this p1)))
(cl-defmethod jm_getHardDriveController_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hardDriveControllerInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getHardDrive_1) (cl-defgeneric jm_getHardDrive_1 (this p1)))
(cl-defmethod jm_getHardDrive_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_hardDriveInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getMachineAccessControlAddress_1) (cl-defgeneric jm_getMachineAccessControlAddress_1 (this p1)))
(cl-defmethod jm_getMachineAccessControlAddress_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_macInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getMonitor_1) (cl-defgeneric jm_getMonitor_1 (this p1)))
(cl-defmethod jm_getMonitor_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_monitorInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getUsb_1) (cl-defgeneric jm_getUsb_1 (this p1)))
(cl-defmethod jm_getUsb_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_usbInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getVideo_1) (cl-defgeneric jm_getVideo_1 (this p1)))
(cl-defmethod jm_getVideo_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_videoInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_getComponent_1) (cl-defgeneric jm_getComponent_1 (this p1)))
(cl-defmethod jm_getComponent_1 ((this LinuxHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_componentInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LinuxHardware))
  (let (l_hardwareBuffer l_size l_componentInterface l_index)
    (cl-block jreturn
        (setf l_hardwareBuffer (StringMaker.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_componentInterfaceVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_componentInterface (jm_get_1 (JR.lexicalField this 'f_componentInterfaceVector) l_index))
            (jm_append_1 l_hardwareBuffer "Component ")
            (jm_appendint_1 l_hardwareBuffer l_index)
            (jm_append_1 l_hardwareBuffer (JR.unescape ": \\n"))
            (jm_append_1 l_hardwareBuffer (jm_toString_0 l_componentInterface))
            (jm_append_1 l_hardwareBuffer (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_hardwareBuffer)))))

    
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
  (let (l_index)
    (cl-block jreturn
        (if (not (null l_nextLine))
            (progn
            (setf l_index (JR.indexOf l_nextLine "Bus"))
            (if (and (>= l_index 0) (< l_index 4))
                (progn
                (cl-return-from jreturn t)))))
        (cl-return-from jreturn nil))))
(JR.inheritStatics "LinuxHardware" "HardwareInterface")


(JR.classPackage "LinuxHardware" "org.allbinary.logic.system.hardware.linux")

