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
;;;; package org.allbinary.logic.system.os

(defclass GenericOperatingSystem (JObject)
  ((f_osName :initform nil)
   (f_osArch :initform nil)
   (f_osVersion :initform nil)
   (f_characterSet :initform nil)
   (f_scalable :initform nil)))

(JR.registerInterfaces (quote GenericOperatingSystem) (quote (OperatingSystemInterface )))

    
(defun GenericOperatingSystem.jnew_0 ()
  (let ((this (make-instance 'GenericOperatingSystem)))
    (GenericOperatingSystem.jinit_0 this)
    this))

(defun GenericOperatingSystem.jinit_0 (this)
    
    
    
    (setf (slot-value this 'f_characterSet) (CharacterSet.jnew_0))
    (setf (slot-value this 'f_scalable) nil)
  (let (l_systemProperties l_stringValidationUtil l_EMPTY_STRING)
    (cl-block jreturn
        (setf l_systemProperties (SystemProperties.jm_getInstance_0))
        (setf l_stringValidationUtil (StringValidationUtil.jm_getInstance_0))
        (setf l_EMPTY_STRING (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING))
        (if (jm_isEmpty_1 l_stringValidationUtil (jm_getName_0 l_systemProperties))
            (progn
            (setf (JR.lexicalField this 'f_osName) l_EMPTY_STRING))
            (progn
            (setf (JR.lexicalField this 'f_osName) (jm_getName_0 l_systemProperties))))
        (if (jm_isEmpty_1 l_stringValidationUtil (jm_getArch_0 l_systemProperties))
            (progn
            (setf (JR.lexicalField this 'f_osArch) l_EMPTY_STRING))
            (progn
            (setf (JR.lexicalField this 'f_osArch) (jm_getArch_0 l_systemProperties))))
        (if (jm_isEmpty_1 l_stringValidationUtil (jm_getVersion_0 l_systemProperties))
            (progn
            (setf (JR.lexicalField this 'f_osVersion) l_EMPTY_STRING))
            (progn
            (setf (JR.lexicalField this 'f_osVersion) (jm_getVersion_0 l_systemProperties))))))
  this)

    
(unless (fboundp 'jm_getName_0) (cl-defgeneric jm_getName_0 (this)))
(cl-defmethod jm_getName_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_osName)))))

    
(unless (fboundp 'jm_getVersion_0) (cl-defgeneric jm_getVersion_0 (this)))
(cl-defmethod jm_getVersion_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_osVersion)))))

    
(unless (fboundp 'jm_getArch_0) (cl-defgeneric jm_getArch_0 (this)))
(cl-defmethod jm_getArch_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_osArch)))))

    
(unless (fboundp 'jm_getCharacterSet_0) (cl-defgeneric jm_getCharacterSet_0 (this)))
(cl-defmethod jm_getCharacterSet_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_characterSet)))))

    
(unless (fboundp 'jm_isOverScan_0) (cl-defgeneric jm_isOverScan_0 (this)))
(cl-defmethod jm_isOverScan_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_getOverScanXPercent_0) (cl-defgeneric jm_getOverScanXPercent_0 (this)))
(cl-defmethod jm_getOverScanXPercent_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 100))))

    
(unless (fboundp 'jm_getOverScanYPercent_0) (cl-defgeneric jm_getOverScanYPercent_0 (this)))
(cl-defmethod jm_getOverScanYPercent_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 100))))

    
(unless (fboundp 'jm_isScalable_0) (cl-defgeneric jm_isScalable_0 (this)))
(cl-defmethod jm_isScalable_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_scalable)))))

    
(unless (fboundp 'jm_isAutoHide_0) (cl-defgeneric jm_isAutoHide_0 (this)))
(cl-defmethod jm_isAutoHide_0 ((this GenericOperatingSystem))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GenericOperatingSystem))
  (let (l_NEW_LINE l_osBuffer)
    (cl-block jreturn
        (setf l_NEW_LINE (slot-value (CommonSeps.jm_getInstance_0) 'f_NEW_LINE))
        (setf l_osBuffer (StringMaker.jnew_0))
        (jm_append_1 l_osBuffer (JR.unescape "Operating System Info: \\n"))
        (jm_append_1 l_osBuffer (jm_getName_0 this))
        (jm_append_1 l_osBuffer l_NEW_LINE)
        (jm_append_1 l_osBuffer (jm_getArch_0 this))
        (jm_append_1 l_osBuffer l_NEW_LINE)
        (jm_append_1 l_osBuffer (jm_getVersion_0 this))
        (jm_append_1 l_osBuffer l_NEW_LINE)
        (jm_append_1 l_osBuffer (jm_toString_1 (StringUtil.jm_getInstance_0) (jm_getCharacterSet_0 this)))
        (jm_append_1 l_osBuffer l_NEW_LINE)
        (cl-return-from jreturn (jm_toString_0 l_osBuffer)))))
(JR.inheritStatics "GenericOperatingSystem" "OperatingSystemInterface")


(JR.classPackage "GenericOperatingSystem" "org.allbinary.logic.system.os")

