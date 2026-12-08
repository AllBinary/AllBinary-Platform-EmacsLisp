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
;;;; package org.allbinary.media.graphics.geography.map

(defclass GeographicMapCellTypeFactory (JObject)
  ((f_logUtil :initform nil)
   (f_geographicMapCellTypeArray :initform nil)))

(defvar GeographicMapCellTypeFactory.jcell_instance :jnone)
(defun GeographicMapCellTypeFactory.jstatic_instance ()
  (when (eq GeographicMapCellTypeFactory.jcell_instance :jnone) (setq GeographicMapCellTypeFactory.jcell_instance nil) (setq GeographicMapCellTypeFactory.jcell_instance (GeographicMapCellTypeFactory.jnew_0)))
  GeographicMapCellTypeFactory.jcell_instance)
(defun GeographicMapCellTypeFactory.jset_instance (value) (setq GeographicMapCellTypeFactory.jcell_instance value))
(gv-define-simple-setter GeographicMapCellTypeFactory.jstatic_instance GeographicMapCellTypeFactory.jset_instance)

(defun GeographicMapCellTypeFactory.jnew_0 ()
  (let ((this (make-instance 'GeographicMapCellTypeFactory)))
    (GeographicMapCellTypeFactory.jinit_0 this)
    this))

(defun GeographicMapCellTypeFactory.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_geographicMapCellTypeArray) (JR.newArray nil 512))
  this)

    
(defun GeographicMapCellTypeFactory.jm_getInstance_0 ()
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (GeographicMapCellTypeFactory.jstatic_instance)))))

    
(unless (fboundp 'jm_get_1) (cl-defgeneric jm_get_1 (this p1)))
(cl-defmethod jm_get_1 ((this GeographicMapCellTypeFactory) l_type)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (aref (JR.lexicalField this 'f_geographicMapCellTypeArray) l_type)))))

    
(unless (fboundp 'jm_getGeographicMapCellTypeArray_0) (cl-defgeneric jm_getGeographicMapCellTypeArray_0 (this)))
(cl-defmethod jm_getGeographicMapCellTypeArray_0 ((this GeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_geographicMapCellTypeArray)))))

    
(unless (fboundp 'jm_getStartType_0) (cl-defgeneric jm_getStartType_0 (this)))
(cl-defmethod jm_getStartType_0 ((this GeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getEndType_0) (cl-defgeneric jm_getEndType_0 (this)))
(cl-defmethod jm_getEndType_0 ((this GeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_getEmptyType_0) (cl-defgeneric jm_getEmptyType_0 (this)))
(cl-defmethod jm_getEmptyType_0 ((this GeographicMapCellTypeFactory))
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))

    
(unless (fboundp 'jm_isPath_1) (cl-defgeneric jm_isPath_1 (this p1)))
(cl-defmethod jm_isPath_1 ((this GeographicMapCellTypeFactory) l_cellType)
  (let ()
    (cl-block jreturn
        (JR.throw (JR.newException "RuntimeException")))))


(JR.classPackage "GeographicMapCellTypeFactory" "org.allbinary.media.graphics.geography.map")

