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
;;;; package org.allbinary.logic.system.hardware.android

(defclass AndroidHardware (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_componentInterfaceVector :initform nil)
   (f_PROC_BUS_INPUT_DIRECTORY :initform nil)
   (f_DEVICES :initform nil)
   (f_MINHARDWARE :initform 0)))

(JR.registerInterfaces (quote AndroidHardware) (quote (HardwareInterface )))

    
(defun AndroidHardware.jnew_0 ()
  (let ((this (make-instance 'AndroidHardware)))
    (AndroidHardware.jinit_0 this)
    this))

(defun AndroidHardware.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_componentInterfaceVector) (BasicArrayListD.jnew_0))
    (setf (slot-value this 'f_PROC_BUS_INPUT_DIRECTORY) "/proc/bus/input/")
    (setf (slot-value this 'f_DEVICES) (JR.concat (JR.lexicalField this 'f_PROC_BUS_INPUT_DIRECTORY) "devices/"))
    (setf (slot-value this 'f_MINHARDWARE) 3)
  (let (l_size)
    (cl-block jreturn
        (jm_init_1 this (JR.lexicalField this 'f_DEVICES))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_componentInterfaceVector)))
        (if (< l_size (JR.lexicalField this 'f_MINHARDWARE))
            (progn
            (JR.throw (JR.newException "Exception" "Not Enough Data For A Valid License On Linux"))))))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this AndroidHardware) l_filePath)
  (let (l_lineNumberReader)
    (cl-block jreturn
        (setf l_lineNumberReader (NullCloseable.jstatic_NULL_CLOSEABLE))
        (unwind-protect (condition-case jcaught (progn
            (setf l_lineNumberReader (jm_get_1 this l_filePath))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) (JR.concat "Hardware Data: " (jm_toString_0 this)) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_INIT) l_e)
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not (null l_lineNumberReader))
                (progn
                (jm_close_0 l_lineNumberReader))))))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this AndroidHardware) l_filePath)
  (let (l_pciFile l_lineNumberReader l_nextLine)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_componentInterfaceVector) (BasicArrayListD.jnew_0))
        (setf l_pciFile (FileReader.jnew_1 l_filePath))
        (setf l_lineNumberReader (LineNumberReader.jnew_1 l_pciFile))
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) "File Found" this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_nextLine (jm_readLine_0 l_lineNumberReader))
        (cl-block jbreak (while (not (null l_nextLine))
                (cl-block jcontinue
            (setf l_nextLine (jm_readLine_0 l_lineNumberReader))
            (jm_add_1 (JR.lexicalField this 'f_componentInterfaceVector) (UnknownHardware.jnew_1 l_nextLine)))))
        (cl-return-from jreturn l_lineNumberReader))))

    
(unless (fboundp 'jm_getComponent_1) (cl-defgeneric jm_getComponent_1 (this p1)))
(cl-defmethod jm_getComponent_1 ((this AndroidHardware) l_index)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_componentInterfaceVector) l_index)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this AndroidHardware))
  (let (l_stringBuilder l_size l_componentInterface l_index)
    (cl-block jreturn
        (setf l_stringBuilder (StringMaker.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_componentInterfaceVector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_componentInterface (jm_get_1 (JR.lexicalField this 'f_componentInterfaceVector) l_index))
            (jm_append_1 l_stringBuilder (jm_toString_0 l_componentInterface))
            (jm_append_1 l_stringBuilder (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringBuilder)))))

    
(unless (fboundp 'jm_compareTo_1) (cl-defgeneric jm_compareTo_1 (this p1)))
(cl-defmethod jm_compareTo_1 ((this AndroidHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t))))

    
(unless (fboundp 'jm_difference_1) (cl-defgeneric jm_difference_1 (this p1)))
(cl-defmethod jm_difference_1 ((this AndroidHardware) l_hardwareInterface)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (slot-value (StdUtil.jm_getInstance_0) 'f_NULL_TABLE)))))
(JR.inheritStatics "AndroidHardware" "HardwareInterface")


(JR.classPackage "AndroidHardware" "org.allbinary.logic.system.hardware.android")

