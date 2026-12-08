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
;;;; package org.allbinary.logic.system.hardware.components.linux

(defclass Cpu (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_CPUFILE :initform nil)
   (f_cpuHashMap :initform nil)))

(JR.registerInterfaces (quote Cpu) (quote (CpuInterface HardwareComponentInterface )))

    
(defun Cpu.jnew_1 (l_filePath)
  (let ((this (make-instance 'Cpu)))
    (Cpu.jinit_1 this l_filePath)
    this))

(defun Cpu.jinit_1 (this l_filePath)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_CPUFILE) "/proc/cpuinfo")
    
  (let ()
    (cl-block jreturn
        (jm_init_1 this l_filePath)))
  this)

    
(defun Cpu.jnew_0 ()
  (let ((this (make-instance 'Cpu)))
    (Cpu.jinit_0 this)
    this))

(defun Cpu.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    (setf (slot-value this 'f_CPUFILE) "/proc/cpuinfo")
    
  (let ()
    (cl-block jreturn
        (jm_init_1 this (JR.lexicalField this 'f_CPUFILE))))
  this)

    
(unless (fboundp 'jm_init_1) (cl-defgeneric jm_init_1 (this p1)))
(cl-defmethod jm_init_1 ((this Cpu) l_filePath)
  (let (l_lineNumberReader)
    (cl-block jreturn
        (setf l_lineNumberReader nil)
        (condition-case jcaught (progn
            (jm_init_2 this l_lineNumberReader l_filePath)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OS))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_append_1 (jm_append_1 (StringMaker.jnew_0) "Cpu Data: ") (jm_toString_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR) l_e)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(unless (fboundp 'jm_init_2) (cl-defgeneric jm_init_2 (this p1 p2)))
(cl-defmethod jm_init_2 ((this Cpu) l_lineNumberReader l_filePath)
  (let (l_fileReader l_fileVector l_file l_nextLine l_index l_key l_valueIndex l_value)
    (cl-block jreturn
        (unwind-protect (progn
            (setf l_fileReader (FileReader.jnew_1 l_filePath))
            (setf l_lineNumberReader (LineNumberReader.jnew_1 l_fileReader))
            (setf (JR.lexicalField this 'f_cpuHashMap) (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (if (null l_lineNumberReader)
                (progn
                (setf l_fileVector (jm_search_2 (SubDirectory.jm_getInstance_0) l_filePath (AbFile.jm_createAbFile_1 (slot-value (FilePathData.jm_getInstance_0) 'f_PATH_START))))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_OS))
                    (progn
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 (jm_appendint_1 (jm_append_1 (StringMaker.jnew_0) "Cpu File BasicArrayList Size: ") (jm_size_0 l_fileVector))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
                (if (not (jm_isEmpty_0 l_fileVector))
                    (progn
                    (setf l_file (jm_get_1 l_fileVector 0))
                    (setf l_lineNumberReader (LineNumberReader.jnew_1 (FileReader.jnew_1 (jm_getPath_0 l_file))))))))
            (if (not (null l_lineNumberReader))
                (progn
                (setf l_nextLine (jm_readLine_0 l_lineNumberReader))
                (cl-block jbreak (while (not (null l_nextLine))
                        (cl-block jcontinue
                    (setf l_index (JR.indexOf l_nextLine ?\:))
                    (if (>= l_index 0)
                        (progn
                        (setf l_key (JR.substring l_nextLine 0 l_index))
                        (setf l_valueIndex (JR.i32 (+ l_index 1)))
                        (setf l_value (JR.substring l_nextLine l_valueIndex (length l_nextLine)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_PROCESSOR))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_PROCESSOR) l_value)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_VENDORID))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_VENDORID) l_value)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_CPUFAMILY))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_CPUFAMILY) l_value)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_MODEL))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_MODEL) l_value)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_MODELNAME))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_MODELNAME) l_value)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_STEPPING))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_STEPPING) l_value)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_CPUMHZ))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_CPUMHZ) l_value)))
                        (if (>= (JR.indexOf l_key (JR.toString (CpuInfo.jstatic_CACHESIZE))) 0)
                            (progn
                            (jm_put_2 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_CACHESIZE) l_value)))))
                    (setf l_nextLine (jm_readLine_0 l_lineNumberReader))))))))
            (progn
            (if (not (null l_lineNumberReader))
                (progn
                (jm_close_0 l_lineNumberReader))))))))

    
(unless (fboundp 'jm_getProcessor_0) (cl-defgeneric jm_getProcessor_0 (this)))
(cl-defmethod jm_getProcessor_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_PROCESSOR))))))

    
(unless (fboundp 'jm_getVendorId_0) (cl-defgeneric jm_getVendorId_0 (this)))
(cl-defmethod jm_getVendorId_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_VENDORID))))))

    
(unless (fboundp 'jm_getCpuFamily_0) (cl-defgeneric jm_getCpuFamily_0 (this)))
(cl-defmethod jm_getCpuFamily_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_CPUFAMILY))))))

    
(unless (fboundp 'jm_getModel_0) (cl-defgeneric jm_getModel_0 (this)))
(cl-defmethod jm_getModel_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_MODEL))))))

    
(unless (fboundp 'jm_getModelName_0) (cl-defgeneric jm_getModelName_0 (this)))
(cl-defmethod jm_getModelName_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_MODELNAME))))))

    
(unless (fboundp 'jm_getStepping_0) (cl-defgeneric jm_getStepping_0 (this)))
(cl-defmethod jm_getStepping_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_STEPPING))))))

    
(unless (fboundp 'jm_getCpuSpeed_0) (cl-defgeneric jm_getCpuSpeed_0 (this)))
(cl-defmethod jm_getCpuSpeed_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_CPUMHZ))))))

    
(unless (fboundp 'jm_getCacheSize_0) (cl-defgeneric jm_getCacheSize_0 (this)))
(cl-defmethod jm_getCacheSize_0 ((this Cpu))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_get_1 (JR.lexicalField this 'f_cpuHashMap) (CpuInfo.jstatic_CACHESIZE))))))

    
(JR.defmethod jm_compareTo_1 ((this Cpu) l_cpuInterface)
  (JR.overload (list
    (list (lambda ( l_cpuInterface) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t)))) (list "L:CpuInterface"))
    (list (lambda ( l_componentInterface) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn t)))) (list "L:HardwareComponentInterface"))) l_cpuInterface))

    
    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this Cpu))
  (let (l_commonLabels l_commonSeps l_stringMaker)
    (cl-block jreturn
        (setf l_commonLabels (CommonLabels.jm_getInstance_0))
        (setf l_commonSeps (CommonSeps.jm_getInstance_0))
        (setf l_stringMaker (StringMaker.jnew_0))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_PROCESSOR))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getProcessor_0 this))
        (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_VENDORID))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getVendorId_0 this))
        (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_CPUFAMILY))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getCpuFamily_0 this))
        (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_MODEL))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getModel_0 this))
        (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_MODELNAME))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getModelName_0 this))
        (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_STEPPING))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getStepping_0 this))
        (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_CPUMHZ))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getCpuSpeed_0 this))
        (jm_append_1 l_stringMaker (slot-value l_commonSeps 'f_NEW_LINE))
        (jm_append_1 (jm_append_1 (jm_append_1 l_stringMaker (JR.toString (CpuInfo.jstatic_CACHESIZE))) (slot-value l_commonLabels 'f_COLON_SEP)) (jm_getCacheSize_0 this))
        (cl-return-from jreturn (jm_toString_0 l_stringMaker)))))
(JR.inheritStatics "Cpu" "CpuInterface")
(JR.inheritStatics "Cpu" "HardwareComponentInterface")


(JR.classPackage "Cpu" "org.allbinary.logic.system.hardware.components.linux")

