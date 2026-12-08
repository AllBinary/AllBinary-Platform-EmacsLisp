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
;;;; package org.allbinary.logic.communication.http

(defclass AcceptableResponse (JObject)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)))

    
(defun AcceptableResponse.jnew_3 (l_candidate l_tagName l_index)
  (let ((this (make-instance 'AcceptableResponse)))
    (AcceptableResponse.jinit_3 this l_candidate l_tagName l_index)
    this))

(defun AcceptableResponse.jinit_3 (this l_candidate l_tagName l_index)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
  (let (l_acceptableResponseUtil)
    (cl-block jreturn
        (jm_putF_3 (JR.lexicalField this 'f_logUtil) l_tagName this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))
        (setf l_acceptableResponseUtil (AcceptableResponseUtil.jm_getInstance_0))
        (jm_addAt_2 (slot-value l_acceptableResponseUtil 'f_candidateVector) l_index l_candidate)
        (jm_addAt_2 (slot-value l_acceptableResponseUtil 'f_tagNameVector) l_index l_tagName)))
  this)


(JR.classPackage "AcceptableResponse" "org.allbinary.logic.communication.http")

