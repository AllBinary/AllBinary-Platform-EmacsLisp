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
;;;; package org.allbinary.logic.communication.java.vm.stats

(defclass JvmStatistics (JObject)
  ((f_runtime :initform nil)))

    
(defun JvmStatistics.jnew_0 ()
  (let ((this (make-instance 'JvmStatistics)))
    (JvmStatistics.jinit_0 this)
    this))

(defun JvmStatistics.jinit_0 (this)
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_runtime) (Runtime.jm_getRuntime_0))))
  this)

    
(unless (fboundp 'jm_getFreeMemoryBytes_0) (cl-defgeneric jm_getFreeMemoryBytes_0 (this)))
(cl-defmethod jm_getFreeMemoryBytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_freeMemory_0 (JR.lexicalField this 'f_runtime))))))

    
(unless (fboundp 'jm_getFreeMemoryKilobytes_0) (cl-defgeneric jm_getFreeMemoryKilobytes_0 (this)))
(cl-defmethod jm_getFreeMemoryKilobytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (jm_getFreeMemoryBytes_0 this) 1024)))))

    
(unless (fboundp 'jm_getFreeMemoryMegabytes_0) (cl-defgeneric jm_getFreeMemoryMegabytes_0 (this)))
(cl-defmethod jm_getFreeMemoryMegabytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (jm_getFreeMemoryKilobytes_0 this) 1024)))))

    
(unless (fboundp 'jm_getMaxMemoryBytes_0) (cl-defgeneric jm_getMaxMemoryBytes_0 (this)))
(cl-defmethod jm_getMaxMemoryBytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_maxMemory_0 (JR.lexicalField this 'f_runtime))))))

    
(unless (fboundp 'jm_getMaxMemoryKilobytes_0) (cl-defgeneric jm_getMaxMemoryKilobytes_0 (this)))
(cl-defmethod jm_getMaxMemoryKilobytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (jm_getMaxMemoryBytes_0 this) 1024)))))

    
(unless (fboundp 'jm_getMaxMemoryMegabytes_0) (cl-defgeneric jm_getMaxMemoryMegabytes_0 (this)))
(cl-defmethod jm_getMaxMemoryMegabytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (jm_getMaxMemoryKilobytes_0 this) 1024)))))

    
(unless (fboundp 'jm_getTotalMemoryBytes_0) (cl-defgeneric jm_getTotalMemoryBytes_0 (this)))
(cl-defmethod jm_getTotalMemoryBytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_totalMemory_0 (JR.lexicalField this 'f_runtime))))))

    
(unless (fboundp 'jm_getTotalMemoryKilobytes_0) (cl-defgeneric jm_getTotalMemoryKilobytes_0 (this)))
(cl-defmethod jm_getTotalMemoryKilobytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (jm_getTotalMemoryBytes_0 this) 1024)))))

    
(unless (fboundp 'jm_getTotalMemoryMegabytes_0) (cl-defgeneric jm_getTotalMemoryMegabytes_0 (this)))
(cl-defmethod jm_getTotalMemoryMegabytes_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.ldiv (jm_getTotalMemoryKilobytes_0 this) 1024)))))

    
(unless (fboundp 'jm_getFreeMemoryBytesLong_0) (cl-defgeneric jm_getFreeMemoryBytesLong_0 (this)))
(cl-defmethod jm_getFreeMemoryBytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFreeMemoryBytes_0 this)))))

    
(unless (fboundp 'jm_getFreeMemoryKilobytesLong_0) (cl-defgeneric jm_getFreeMemoryKilobytesLong_0 (this)))
(cl-defmethod jm_getFreeMemoryKilobytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFreeMemoryKilobytes_0 this)))))

    
(unless (fboundp 'jm_getFreeMemoryMegabytesLong_0) (cl-defgeneric jm_getFreeMemoryMegabytesLong_0 (this)))
(cl-defmethod jm_getFreeMemoryMegabytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getFreeMemoryMegabytes_0 this)))))

    
(unless (fboundp 'jm_getMaxMemoryBytesLong_0) (cl-defgeneric jm_getMaxMemoryBytesLong_0 (this)))
(cl-defmethod jm_getMaxMemoryBytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getMaxMemoryBytes_0 this)))))

    
(unless (fboundp 'jm_getMaxMemoryKilobytesLong_0) (cl-defgeneric jm_getMaxMemoryKilobytesLong_0 (this)))
(cl-defmethod jm_getMaxMemoryKilobytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getMaxMemoryKilobytes_0 this)))))

    
(unless (fboundp 'jm_getMaxMemoryMegabytesLong_0) (cl-defgeneric jm_getMaxMemoryMegabytesLong_0 (this)))
(cl-defmethod jm_getMaxMemoryMegabytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getMaxMemoryMegabytes_0 this)))))

    
(unless (fboundp 'jm_getTotalMemoryBytesLong_0) (cl-defgeneric jm_getTotalMemoryBytesLong_0 (this)))
(cl-defmethod jm_getTotalMemoryBytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTotalMemoryBytes_0 this)))))

    
(unless (fboundp 'jm_getTotalMemoryKilobytesLong_0) (cl-defgeneric jm_getTotalMemoryKilobytesLong_0 (this)))
(cl-defmethod jm_getTotalMemoryKilobytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTotalMemoryKilobytes_0 this)))))

    
(unless (fboundp 'jm_getTotalMemoryMegabytesLong_0) (cl-defgeneric jm_getTotalMemoryMegabytesLong_0 (this)))
(cl-defmethod jm_getTotalMemoryMegabytesLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getTotalMemoryMegabytes_0 this)))))

    
(unless (fboundp 'jm_getFreeMemoryBytesString_0) (cl-defgeneric jm_getFreeMemoryBytesString_0 (this)))
(cl-defmethod jm_getFreeMemoryBytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getFreeMemoryBytesLong_0 this))))))

    
(unless (fboundp 'jm_getFreeMemoryKilobytesString_0) (cl-defgeneric jm_getFreeMemoryKilobytesString_0 (this)))
(cl-defmethod jm_getFreeMemoryKilobytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getFreeMemoryKilobytesLong_0 this))))))

    
(unless (fboundp 'jm_getFreeMemoryMegabytesString_0) (cl-defgeneric jm_getFreeMemoryMegabytesString_0 (this)))
(cl-defmethod jm_getFreeMemoryMegabytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getFreeMemoryMegabytesLong_0 this))))))

    
(unless (fboundp 'jm_getMaxMemoryBytesString_0) (cl-defgeneric jm_getMaxMemoryBytesString_0 (this)))
(cl-defmethod jm_getMaxMemoryBytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getMaxMemoryBytesLong_0 this))))))

    
(unless (fboundp 'jm_getMaxMemoryKilobytesString_0) (cl-defgeneric jm_getMaxMemoryKilobytesString_0 (this)))
(cl-defmethod jm_getMaxMemoryKilobytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getMaxMemoryKilobytesLong_0 this))))))

    
(unless (fboundp 'jm_getMaxMemoryMegabytesString_0) (cl-defgeneric jm_getMaxMemoryMegabytesString_0 (this)))
(cl-defmethod jm_getMaxMemoryMegabytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getMaxMemoryMegabytesLong_0 this))))))

    
(unless (fboundp 'jm_getTotalMemoryBytesString_0) (cl-defgeneric jm_getTotalMemoryBytesString_0 (this)))
(cl-defmethod jm_getTotalMemoryBytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getTotalMemoryBytesLong_0 this))))))

    
(unless (fboundp 'jm_getTotalMemoryKilobytesString_0) (cl-defgeneric jm_getTotalMemoryKilobytesString_0 (this)))
(cl-defmethod jm_getTotalMemoryKilobytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getTotalMemoryKilobytesLong_0 this))))))

    
(unless (fboundp 'jm_getTotalMemoryMegabytesString_0) (cl-defgeneric jm_getTotalMemoryMegabytesString_0 (this)))
(cl-defmethod jm_getTotalMemoryMegabytesString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getTotalMemoryMegabytesLong_0 this))))))

    
(unless (fboundp 'jm_getNumberOfThreads_0) (cl-defgeneric jm_getNumberOfThreads_0 (this)))
(cl-defmethod jm_getNumberOfThreads_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.i64 (Thread.jm_activeCount_0))))))

    
(unless (fboundp 'jm_getNumberOfThreadsLong_0) (cl-defgeneric jm_getNumberOfThreadsLong_0 (this)))
(cl-defmethod jm_getNumberOfThreadsLong_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_getNumberOfThreads_0 this)))))

    
(unless (fboundp 'jm_getNumberOfThreadsString_0) (cl-defgeneric jm_getNumberOfThreadsString_0 (this)))
(cl-defmethod jm_getNumberOfThreadsString_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_toString_0 (jm_getNumberOfThreadsLong_0 this))))))

    
(unless (fboundp 'jm_collectGarbage_0) (cl-defgeneric jm_collectGarbage_0 (this)))
(cl-defmethod jm_collectGarbage_0 ((this JvmStatistics))
  (let ()
    (cl-block jreturn
        (jm_gc_0 (JR.lexicalField this 'f_runtime)))))


(JR.classPackage "JvmStatistics" "org.allbinary.logic.communication.java.vm.stats")

