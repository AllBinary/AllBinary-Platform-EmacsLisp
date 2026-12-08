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
;;;; package org.allbinary.media.graphics.geography.map.topview

(defclass BasicTopViewGeographicMapCellType (JObject)
  ((f_logUtil :initform nil)
   (f_name :initform nil)
   (f_cost :initform 0)
   (f_types :initform nil)))

    
(defun BasicTopViewGeographicMapCellType.jm_createType_3 (l_name l_type l_cost)
  (let (l_types)
    (cl-block jreturn
        (setf l_types (BasicArrayListS.jnew_1 1))
        (jm_add_1 l_types l_type)
        (cl-return-from jreturn (BasicTopViewGeographicMapCellType.jnew_3 l_name l_types l_cost)))))

    
(defun BasicTopViewGeographicMapCellType.jnew_3 (l_name l_types l_cost)
  (let ((this (make-instance 'BasicTopViewGeographicMapCellType)))
    (BasicTopViewGeographicMapCellType.jinit_3 this l_name l_types l_cost)
    this))

(defun BasicTopViewGeographicMapCellType.jinit_3 (this l_name l_types l_cost)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    
    
    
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
            (if (null (aref (jm_getGeographicMapCellTypeArray_0 (GeographicMapCellTypeFactory.jm_getInstance_0)) l_type))
                (progn
                (RaceTrackGeographicMapCellType.jnew_4 l_name l_type l_cost 0))
                (progn
                nil))
            (setf (aref l_typeArray l_index) l_type))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (setf (JR.lexicalField this 'f_name) l_name)
        (setf (JR.lexicalField this 'f_cost) l_cost)
        (setf (JR.lexicalField this 'f_types) l_typeArray)))
  this)

    
(unless (fboundp 'jm_isType_1) (cl-defgeneric jm_isType_1 (this p1)))
(cl-defmethod jm_isType_1 ((this BasicTopViewGeographicMapCellType) l_type)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_hasType_1 this (jm_getType_0 l_type))))))

    
(unless (fboundp 'jm_hasType_1) (cl-defgeneric jm_hasType_1 (this p1)))
(cl-defmethod jm_hasType_1 ((this BasicTopViewGeographicMapCellType) l_type)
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

    
(unless (fboundp 'jm_getTypes_0) (cl-defgeneric jm_getTypes_0 (this)))
(cl-defmethod jm_getTypes_0 ((this BasicTopViewGeographicMapCellType))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_types)))))

    
(unless (fboundp 'jm_toString_0) (cl-defgeneric jm_toString_0 (this)))
(cl-defmethod jm_toString_0 ((this BasicTopViewGeographicMapCellType))
  (let (l_stringMaker l_size l_index)
    (cl-block jreturn
        (setf l_stringMaker (StringMaker.jnew_0))
        (setf l_size (length (JR.lexicalField this 'f_types)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (jm_append_1 (jm_appendint_1 l_stringMaker (aref (JR.lexicalField this 'f_types) l_index)) (slot-value (CommonSeps.jm_getInstance_0) 'f_COMMA)))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn (jm_toString_0 l_stringMaker)))))


(JR.classPackage "BasicTopViewGeographicMapCellType" "org.allbinary.media.graphics.geography.map.topview")

