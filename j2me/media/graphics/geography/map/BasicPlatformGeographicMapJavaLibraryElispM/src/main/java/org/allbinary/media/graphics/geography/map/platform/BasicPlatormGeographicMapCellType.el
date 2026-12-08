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
;;;; package org.allbinary.media.graphics.geography.map.platform

(defclass BasicPlatormGeographicMapCellType (JObject)
  ((f_types :initform nil)))

    
(defun BasicPlatormGeographicMapCellType.jm_createType_1 (l_type)
  (let (l_types l_basicPlatormGeographicMapCellType)
    (cl-block jreturn
        (setf l_types (BasicArrayListS.jnew_1 1))
        (jm_add_1 l_types (jm_getAt_1 (SmallIntegerSingletonFactory.jm_getInstance_0) l_type))
        (setf l_basicPlatormGeographicMapCellType (BasicPlatormGeographicMapCellType.jnew_1 l_types))
        (cl-return-from jreturn l_basicPlatormGeographicMapCellType))))

    
(defun BasicPlatormGeographicMapCellType.jnew_1 (l_types)
  (let ((this (make-instance 'BasicPlatormGeographicMapCellType)))
    (BasicPlatormGeographicMapCellType.jinit_1 this l_types)
    this))

(defun BasicPlatormGeographicMapCellType.jinit_1 (this l_types)
    
  (let (l_size l_typeArray l_typeAsInteger l_type l_index)
    (cl-block jreturn
        (setf l_size (jm_size_0 l_types))
        (setf l_typeArray (JR.tagArray "I" (JR.newArray 0 l_size)))
        (setf l_typeAsInteger nil)
        (setf l_type 0)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_typeAsInteger (jm_get_1 l_types l_index))
            (setf l_type (jm_intValue_0 l_typeAsInteger))
            (GeographicMapCellType.jnew_2 l_type 0)
            (setf (aref l_typeArray l_index) l_type))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_types) l_typeArray)))
  this)

    
(unless (fboundp 'jm_isType_1) (cl-defgeneric jm_isType_1 (this p1)))
(cl-defmethod jm_isType_1 ((this BasicPlatormGeographicMapCellType) l_type)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_hasType_1 this (jm_getType_0 l_type))))))

    
(unless (fboundp 'jm_hasType_1) (cl-defgeneric jm_hasType_1 (this p1)))
(cl-defmethod jm_hasType_1 ((this BasicPlatormGeographicMapCellType) l_type)
  (let (l_size l_index)
    (cl-block jreturn
        (setf l_size (length (JR.lexicalField this 'f_types)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (if (= (aref (JR.lexicalField this 'f_types) l_index) l_type)
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil))))


(JR.classPackage "BasicPlatormGeographicMapCellType" "org.allbinary.media.graphics.geography.map.platform")

