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
;;;; package org.allbinary.logic.communication.log.config

(defclass LoggingInitInfo (JObject)
  ())

(defvar LoggingInitInfo.jcell_INITFILENAME :jnone)
(defun LoggingInitInfo.jstatic_INITFILENAME ()
  (when (eq LoggingInitInfo.jcell_INITFILENAME :jnone) (setq LoggingInitInfo.jcell_INITFILENAME nil) (setq LoggingInitInfo.jcell_INITFILENAME "logConfig.xml"))
  LoggingInitInfo.jcell_INITFILENAME)
(defun LoggingInitInfo.jset_INITFILENAME (value) (setq LoggingInitInfo.jcell_INITFILENAME value))
(gv-define-simple-setter LoggingInitInfo.jstatic_INITFILENAME LoggingInitInfo.jset_INITFILENAME)

(defvar LoggingInitInfo.jcell_PACKAGE :jnone)
(defun LoggingInitInfo.jstatic_PACKAGE ()
  (when (eq LoggingInitInfo.jcell_PACKAGE :jnone) (setq LoggingInitInfo.jcell_PACKAGE nil) (setq LoggingInitInfo.jcell_PACKAGE (slot-value (PATH_GLOBALS.jm_getInstance_0) 'f_INIT_PATH)))
  LoggingInitInfo.jcell_PACKAGE)
(defun LoggingInitInfo.jset_PACKAGE (value) (setq LoggingInitInfo.jcell_PACKAGE value))
(gv-define-simple-setter LoggingInitInfo.jstatic_PACKAGE LoggingInitInfo.jset_PACKAGE)

(defvar LoggingInitInfo.jcell_logConfigInfoList :jnone)
(defun LoggingInitInfo.jstatic_logConfigInfoList ()
  (when (eq LoggingInitInfo.jcell_logConfigInfoList :jnone) (setq LoggingInitInfo.jcell_logConfigInfoList nil) (setq LoggingInitInfo.jcell_logConfigInfoList nil))
  LoggingInitInfo.jcell_logConfigInfoList)
(defun LoggingInitInfo.jset_logConfigInfoList (value) (setq LoggingInitInfo.jcell_logConfigInfoList value))
(gv-define-simple-setter LoggingInitInfo.jstatic_logConfigInfoList LoggingInitInfo.jset_logConfigInfoList)

(defvar LoggingInitInfo.jcell_hasRead :jnone)
(defun LoggingInitInfo.jstatic_hasRead ()
  (when (eq LoggingInitInfo.jcell_hasRead :jnone) (setq LoggingInitInfo.jcell_hasRead nil) (setq LoggingInitInfo.jcell_hasRead nil))
  LoggingInitInfo.jcell_hasRead)
(defun LoggingInitInfo.jset_hasRead (value) (setq LoggingInitInfo.jcell_hasRead value))
(gv-define-simple-setter LoggingInitInfo.jstatic_hasRead LoggingInitInfo.jset_hasRead)

    
(defun LoggingInitInfo.jnew_0 ()
  (let ((this (make-instance 'LoggingInitInfo)))
    (LoggingInitInfo.jinit_0 this)
    this))

(defun LoggingInitInfo.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LoggingInitInfo.jm_getDoc_0 ()
  (let (l_path l_FILEABPATH l_file l_document)
    (cl-block jreturn
        (setf l_path (JR.concat (URLGLOBALS.jm_getWebappPath_0) (LoggingInitInfo.jstatic_PACKAGE)))
        (setf l_FILEABPATH (AbPath.jnew_2 l_path (LoggingInitInfo.jstatic_INITFILENAME)))
        (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_FILEABPATH))
        (setf l_document (DomDocumentHelper.jm_create_1 (AbFileLocalInputStream.jnew_1 l_file)))
        (cl-return-from jreturn l_document))))

    
(defun LoggingInitInfo.jm_write_0 ()
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf (LoggingInitInfo.jstatic_hasRead) nil)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LoggingInitInfo.jm_read_0 ()
  (let (l_document l_logConfigsNodeList l_logConfigsNode l_logConfigNodeVector l_size l_node l_logConfigInfo l_i)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_document (LoggingInitInfo.jm_getDoc_0))
            (setf l_logConfigsNodeList (jm_getElementsByTagName_1 l_document (slot-value (LogConfigsData.jm_getInstance_0) 'f_NAME)))
            (setf l_logConfigsNode (jm_item_1 l_logConfigsNodeList 0))
            (setf l_logConfigNodeVector (DomSearchHelper.jm_getAllNodes_2 (slot-value (LogConfigData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_logConfigsNode)))
            (setf (LoggingInitInfo.jstatic_logConfigInfoList) (BasicArrayListD.jnew_0))
            (setf l_size (jm_size_0 l_logConfigNodeVector))
            (progn
                (setf l_i 0)
                (cl-block jbreak (while (< l_i l_size)
                    (cl-block jcontinue
                (setf l_node (jm_get_1 l_logConfigNodeVector l_i))
                (setf l_logConfigInfo (LogConfig.jnew_1 l_node))
                (jm_add_1 (LoggingInitInfo.jstatic_logConfigInfoList) l_logConfigInfo))
                    (setf l_i (JR.i32 (+ l_i 1))))))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (JR.throw l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LoggingInitInfo.jm_setHasRead_1 (l_value)
  (let ()
    (cl-block jreturn
        (setf (LoggingInitInfo.jstatic_hasRead) l_value))))

    
(defun LoggingInitInfo.jm_updateIfNeeded_0 ()
  (let ()
    (cl-block jreturn
        (if (not (LoggingInitInfo.jstatic_hasRead))
            (progn
            (LoggingInitInfo.jm_read_0)
            (setf (LoggingInitInfo.jstatic_hasRead) t)
            (if (null (LoggingInitInfo.jstatic_logConfigInfoList))
                (progn
                (JR.throw (JR.newException "Exception" "Read Failed")))))))))

    
(unless (fboundp 'jm_isValid_0) (cl-defgeneric jm_isValid_0 (this)))
(cl-defmethod jm_isValid_0 ((this LoggingInitInfo))
  (let ()
    (cl-block jreturn
        (condition-case jcaught (progn
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LoggingInitInfo.jm_set_1 (l_logConfigInfoVector)
  (let ()
    (cl-block jreturn
        (setf (LoggingInitInfo.jstatic_logConfigInfoList) l_logConfigInfoVector))))

    
(defun LoggingInitInfo.jm_get_0 ()
  (let ()
    (cl-block jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (cl-return-from jreturn (LoggingInitInfo.jstatic_logConfigInfoList)))))

    
(defun LoggingInitInfo.jm_getTypeNameList_0 ()
  (let (l_allLogTypeVector l_size l_logConfigInfo l_logTypeVector l_index)
    (cl-block jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (setf l_allLogTypeVector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (LoggingInitInfo.jstatic_logConfigInfoList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_logConfigInfo (aref (slot-value (LoggingInitInfo.jstatic_logConfigInfoList) 'f_objectArray) l_index))
            (setf l_logTypeVector (jm_getTypeVector_0 l_logConfigInfo))
            (if (jm_isEnabled_0 l_logConfigInfo)
                (progn
                (jm_addAllList_1 l_allLogTypeVector l_logTypeVector))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_allLogTypeVector))))

    
(defun LoggingInitInfo.jm_getTypeList_0 ()
  (let (l_allLogTypeVector l_size l_logConfigInfo l_logTypeVector l_index)
    (cl-block jreturn
        (LoggingInitInfo.jm_updateIfNeeded_0)
        (setf l_allLogTypeVector (BasicArrayListD.jnew_0))
        (setf l_size (jm_size_0 (LoggingInitInfo.jstatic_logConfigInfoList)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_logConfigInfo (aref (slot-value (LoggingInitInfo.jstatic_logConfigInfoList) 'f_objectArray) l_index))
            (setf l_logTypeVector (jm_getTypeVector_0 l_logConfigInfo))
            (if (jm_isEnabled_0 l_logConfigInfo)
                (progn
                (jm_addAllList_1 l_allLogTypeVector l_logTypeVector))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn l_allLogTypeVector))))

    
(unless (fboundp 'jm_getNumberOfLogConfigs_0) (cl-defgeneric jm_getNumberOfLogConfigs_0 (this)))
(cl-defmethod jm_getNumberOfLogConfigs_0 ((this LoggingInitInfo))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_size_0 (LoggingInitInfo.jstatic_logConfigInfoList))))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this LoggingInitInfo))
  (let (l_document)
    (cl-block jreturn
        (condition-case jcaught (progn
            (setf l_document (LoggingInitInfo.jm_getDoc_0))
            (cl-return-from jreturn (XmlDocumentHelper.jm_toString_1 l_document))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (cl-return-from jreturn "Error"))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "LoggingInitInfo" "org.allbinary.logic.communication.log.config")

