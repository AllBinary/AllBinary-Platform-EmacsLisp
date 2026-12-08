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
;;;; package org.allbinary.logic.io.file.visitor

(defclass BooleanFileVisitor (JObject)
  ((f_commonStrings :initform nil)
   (f_filterStringBasicArrayList :initform nil)))

(JR.registerInterfaces (quote BooleanFileVisitor) (quote (VisitorInterface )))

    
(defun BooleanFileVisitor.jnew_1 (l_filterStringBasicArrayList)
  (let ((this (make-instance 'BooleanFileVisitor)))
    (BooleanFileVisitor.jinit_1 this l_filterStringBasicArrayList)
    this))

(defun BooleanFileVisitor.jinit_1 (this l_filterStringBasicArrayList)
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
  (let ()
    (cl-block jreturn
        (jm_setFilterStringBasicArrayList_1 this l_filterStringBasicArrayList)
        (PreLogUtil.jm_put_3 (JR.concat "Filter BasicArrayList: " (jm_toString_0 (jm_getFilterStringBasicArrayList_0 this))) this (slot-value (JR.lexicalField this 'f_commonStrings) 'f_CONSTRUCTOR))))
  this)

    
(JR.defmethod jm_visit_1 ((this BooleanFileVisitor) l_anyType)
  (JR.overload (list
    (list (lambda ( l_anyType) 
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (jm_visit_1 this l_anyType))))) (list "L:Any"))
    (list (lambda ( l_file) 
  (let (l_list l_size l_nextFileFilterString l_index)
    (cl-block jreturn
        (setf l_list (jm_getFilterStringBasicArrayList_0 this))
        (setf l_size (jm_size_0 l_list))
        (setf l_nextFileFilterString nil)
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_nextFileFilterString (jm_get_1 l_list l_index))
            (if (jm_booleanValue_0 (jm_visit_2 this l_file l_nextFileFilterString))
                (progn
                (cl-return-from jreturn t))))
                (setf l_index (JR.i32 (+ l_index 1))))))
        (cl-return-from jreturn nil)))) (list "L:AbFile"))) l_anyType))

    
    
(unless (fboundp 'jm_getFilterStringBasicArrayList_0) (cl-defgeneric jm_getFilterStringBasicArrayList_0 (this)))
(cl-defmethod jm_getFilterStringBasicArrayList_0 ((this BooleanFileVisitor))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_filterStringBasicArrayList)))))

    
(unless (fboundp 'jm_setFilterStringBasicArrayList_1) (cl-defgeneric jm_setFilterStringBasicArrayList_1 (this p1)))
(cl-defmethod jm_setFilterStringBasicArrayList_1 ((this BooleanFileVisitor) l_filterStringBasicArrayList)
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_filterStringBasicArrayList) l_filterStringBasicArrayList))))

    
(unless (fboundp 'jm_visit_2) (cl-defgeneric jm_visit_2 (this p1 p2)))
(cl-defmethod jm_visit_2 ((this BooleanFileVisitor) l_file l_fileNameString)
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn nil))))
(JR.inheritStatics "BooleanFileVisitor" "VisitorInterface")


(JR.classPackage "BooleanFileVisitor" "org.allbinary.logic.io.file.visitor")

