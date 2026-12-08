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
;;;; package org.allbinary.game.layer.resources

(defclass OnDemandResourcesFactory (JObject)
  ())

(defun OnDemandResourcesFactory.jnew_0 ()
  (let ((this (make-instance 'OnDemandResourcesFactory)))
    (OnDemandResourcesFactory.jinit_0 this)
    this))

(defun OnDemandResourcesFactory.jinit_0 (this)
  this)

    
(unless (fboundp 'jm_size_0) (cl-defgeneric jm_size_0 (this)))
(cl-defmethod jm_size_0 ((this OnDemandResourcesFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn 0))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this OnDemandResourcesFactory) l_layerId)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (OnDemandResources.jstatic_NULL_ON_DEMAND_RESOURCES)))))


(JR.classPackage "OnDemandResourcesFactory" "org.allbinary.game.layer.resources")

