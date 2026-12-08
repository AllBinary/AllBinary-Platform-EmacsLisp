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
;;;; package org.allbinary.logic.communication.log.config.type

(defclass LogConfigTypes (JObject)
  ())

(defvar LogConfigTypes.jclinit_state nil)
(defun LogConfigTypes.jclinit ()
  (unless LogConfigTypes.jclinit_state
    (setf LogConfigTypes.jclinit_state t)
    (LogConfigTypes.jinitializer))
  nil)

(defvar LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION :jnone)
(defun LogConfigTypes.jstatic_JSP_ERROR_NO_FUNCTION ()
  (LogConfigTypes.jclinit)
  (when (eq LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION :jnone) (setq LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION nil) (setq LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION "in JSP Not In Function"))
  LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION)
(defun LogConfigTypes.jset_JSP_ERROR_NO_FUNCTION (value)
  (LogConfigTypes.jclinit) (setq LogConfigTypes.jcell_JSP_ERROR_NO_FUNCTION value))
(gv-define-simple-setter LogConfigTypes.jstatic_JSP_ERROR_NO_FUNCTION LogConfigTypes.jset_JSP_ERROR_NO_FUNCTION)

(defvar LogConfigTypes.jcell_LOGGING :jnone)
(defun LogConfigTypes.jstatic_LOGGING ()
  (LogConfigTypes.jclinit)
  (when (eq LogConfigTypes.jcell_LOGGING :jnone) (setq LogConfigTypes.jcell_LOGGING nil) (setq LogConfigTypes.jcell_LOGGING (BasicArrayListD.jnew_0)))
  LogConfigTypes.jcell_LOGGING)
(defun LogConfigTypes.jset_LOGGING (value)
  (LogConfigTypes.jclinit) (setq LogConfigTypes.jcell_LOGGING value))
(gv-define-simple-setter LogConfigTypes.jstatic_LOGGING LogConfigTypes.jset_LOGGING)

    
(defun LogConfigTypes.jinitializer ()
  (let ()
    (cl-block jreturn
        (LogConfigTypes.jm_init_0))))

    
(defun LogConfigTypes.jnew_0 ()
  (LogConfigTypes.jclinit)
  (let ((this (make-instance 'LogConfigTypes)))
    (LogConfigTypes.jinit_0 this)
    this))

(defun LogConfigTypes.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun LogConfigTypes.jm_init_0 ()
  (let (l_loggingInitInfo l_logConfigTypeVector)
    (cl-block jreturn
        (condition-case jcaught (progn
            (PreLogUtil.jm_put_3 "Initialize LogconfigTypes" "LogConfigTypes" "init()")
            (LogConfigTypeFactory.jm_getInstance_0)
            (setf l_loggingInitInfo (LoggingInitInfo.jnew_0))
            (setf l_logConfigTypeVector (jm_getTypeList_0 l_loggingInitInfo))
            (PreLogUtil.jm_put_3 (JR.concat "Number Of Log Configs: " (JR.str (jm_getNumberOfLogConfigs_0 l_loggingInitInfo))) "LogConfigTypes" "init()")
            (PreLogUtil.jm_put_3 (JR.concat "Number Of Log Config Type Names: " (JR.str (jm_size_0 l_logConfigTypeVector))) "LogConfigTypes" "init()")
            (jm_addAllList_1 (LogConfigTypes.jstatic_LOGGING) l_logConfigTypeVector)
            (jm_add_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_NETBEANS_MODULE))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (PreLogUtil.jm_putSE_4 "Unable to initialize LogConfigTypes" "LogConfigTypes" "init()" l_e))) (t (signal (car jcaught) (cdr jcaught)))))))))

    
(defun LogConfigTypes.jm_getInstance_1 (l_node)
  (let (l_nameValueNode l_name l_descriptionValueNode l_description l_availableLogConfigTypes l_size l_logConfigType l_index)
    (cl-block jreturn
        (setf l_nameValueNode (DomSearchHelper.jm_getNode_2 (slot-value (LogConfigTypeData.jm_getInstance_0) 'f_NAME) (jm_getChildNodes_0 l_node)))
        (setf l_name (DomNodeHelper.jm_getTextNodeValue_1 l_nameValueNode))
        (setf l_descriptionValueNode (DomSearchHelper.jm_getNodeNoThrow_2 (slot-value (LogConfigTypeData.jm_getInstance_0) 'f_DESCRIPTION) (jm_getChildNodes_0 l_node)))
        (if (not (null l_descriptionValueNode))
            (progn
            (setf l_description (DomNodeHelper.jm_getTextNodeValue_1 l_descriptionValueNode))))
        (setf l_availableLogConfigTypes (LogConfigType.jstatic_availableLogConfigTypes))
        (setf l_size (jm_size_0 l_availableLogConfigTypes))
        (setf l_logConfigType nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_logConfigType (jm_get_1 l_availableLogConfigTypes l_index))
            (if (= (jm_compareTo_1 (jm_getName_0 l_logConfigType) l_name) 0)
                (progn
                (cl-return-from jreturn l_logConfigType))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (JR.throw (JR.newException "Exception" (JR.concat "No Such LogConfigType: " l_name))))))


(JR.classPackage "LogConfigTypes" "org.allbinary.logic.communication.log.config.type")

