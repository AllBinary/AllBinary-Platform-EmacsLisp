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
;;;; package org.allbinary.layer

(defclass SingleLayerLayerProcessor (LayerProcessor)
  ())

    
(defun SingleLayerLayerProcessor.jnew_0 ()
  (let ((this (make-instance 'SingleLayerLayerProcessor)))
    (SingleLayerLayerProcessor.jinit_0 this)
    this))

(defun SingleLayerLayerProcessor.jinit_0 (this)
  (let ()
    (cl-block jreturn
        (progn (JR.superInit "LayerProcessor" 1 this (SingleLayerLayerManager.jnew_0)) nil)))
  this)

    
(unless (fboundp 'jm_process_1) (cl-defgeneric jm_process_1 (this p1)))
(cl-defmethod jm_process_1 ((this SingleLayerLayerProcessor) l_allBinaryLayerManager)
  (if (or (and l_allBinaryLayerManager (with-no-warnings (cl-next-method-p)) (cl-find-class 'AllBinaryLayerManager) (not (JR.instanceOf l_allBinaryLayerManager 'AllBinaryLayerManager)))) (cl-call-next-method)
  (let (l_layerManager)
    (cl-block jreturn
        (setf l_layerManager (jm_getLayerManager_0 this))
        (jm_processAt_3 this l_allBinaryLayerManager (jm_getLayerAt_1 l_layerManager 0) 0)))))
(JR.inheritStatics "SingleLayerLayerProcessor" "LayerProcessor")


(JR.classPackage "SingleLayerLayerProcessor" "org.allbinary.layer")

