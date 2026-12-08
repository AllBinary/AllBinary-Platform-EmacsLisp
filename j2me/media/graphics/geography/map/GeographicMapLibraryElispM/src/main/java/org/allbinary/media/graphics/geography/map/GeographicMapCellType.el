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

(defclass GeographicMapCellType (JObject)
  ((f_logUtil :initform nil)
   (f_type :initform 0)))

(defvar GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY :jnone)
(defun GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY ()
  (when (eq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY :jnone) (setq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY nil) (setq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (JR.newArray nil 0)))
  GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)
(defun GeographicMapCellType.jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY (value) (setq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY value))
(gv-define-simple-setter GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY GeographicMapCellType.jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE_ARRAY)

(defvar GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE :jnone)
(defun GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE ()
  (when (eq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE :jnone) (setq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE nil) (setq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE (GeographicMapCellType.jnew_2 (Integer.jstatic_MIN_VALUE) 0)))
  GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE)
(defun GeographicMapCellType.jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE (value) (setq GeographicMapCellType.jcell_NULL_GEOGRAPHIC_MAP_CELL_TYPE value))
(gv-define-simple-setter GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE GeographicMapCellType.jset_NULL_GEOGRAPHIC_MAP_CELL_TYPE)

    
(defun GeographicMapCellType.jnew_2 (l_type l_reset)
  (let ((this (make-instance 'GeographicMapCellType)))
    (GeographicMapCellType.jinit_2 this l_type l_reset)
    this))

(defun GeographicMapCellType.jinit_2 (this l_type l_reset)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
  (let (l_geographicMapCellTypeFactory l_geographicMapCellTypeArray)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_type) l_type)
        (if (/= l_type (Integer.jstatic_MIN_VALUE))
            (progn
            (setf l_geographicMapCellTypeFactory (GeographicMapCellTypeFactory.jm_getInstance_0))
            (setf l_geographicMapCellTypeArray (jm_getGeographicMapCellTypeArray_0 l_geographicMapCellTypeFactory))
            (if (or (null (aref l_geographicMapCellTypeArray l_type)) (= l_reset 1))
                (progn
                (setf (aref l_geographicMapCellTypeArray l_type) this))
                (progn
                (if (/= l_reset (JR.i32 (- 1)))
                    (progn
                    (JR.throw (JR.newException "RuntimeException"))))))))))
  this)

    
(unless (fboundp 'jm_getType_0) (cl-defgeneric jm_getType_0 (this)))
(cl-defmethod jm_getType_0 ((this GeographicMapCellType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_type)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this GeographicMapCellType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.toString (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) (JR.lexicalField this 'f_type)))))))


(JR.classPackage "GeographicMapCellType" "org.allbinary.media.graphics.geography.map")

