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
;;;; package org.allbinary.logic.control.workflow

(defclass RequestWorkFlowFactory (JObject)
  ())

    
(defun RequestWorkFlowFactory.jnew_0 ()
  (let ((this (make-instance 'RequestWorkFlowFactory)))
    (RequestWorkFlowFactory.jinit_0 this)
    this))

(defun RequestWorkFlowFactory.jinit_0 (this)
  (let ()
    (cl-block jreturn nil))
  this)

    
(defun RequestWorkFlowFactory.jm_getInstance_4 (l_request l_response l_servletConfig l_servletContext)
  (let (l_httpRequest l_requestCommand l_index l_storeName l_requestName)
    (cl-block jreturn
        (setf l_httpRequest l_request)
        (setf l_requestCommand (jm_getPathInfo_0 l_httpRequest))
        (setf l_index (JR.indexOf l_requestCommand (slot-value (AbPathData.jm_getInstance_0) 'f_SEPARATOR)))
        (setf l_storeName (JR.substring l_requestCommand 0 l_index))
        (setf l_requestName (JR.substring l_requestCommand l_index (length l_requestCommand)))
        (cl-return-from jreturn (jm_get_2 (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0)) l_requestName l_storeName)))))

    
(defun RequestWorkFlowFactory.jm_getInstance_2 (l_hashMap l_pageContext)
  (let (l_workFlowName l_weblisketSession l_storeName)
    (cl-block jreturn
        (setf l_workFlowName (jm_getParameter_1 (jm_getRequest_0 l_pageContext) (slot-value (WorkFlowData.jm_getInstance_0) 'f_NAME)))
        (setf l_weblisketSession (WeblisketSession.jnew_2 l_hashMap l_pageContext))
        (setf l_storeName (jm_getStoreName_0 l_weblisketSession))
        (cl-return-from jreturn (jm_get_2 (jm_create2_0 (WorkFlowEntityFactory.jm_getInstance_0)) l_workFlowName l_storeName)))))


(JR.classPackage "RequestWorkFlowFactory" "org.allbinary.logic.control.workflow")

