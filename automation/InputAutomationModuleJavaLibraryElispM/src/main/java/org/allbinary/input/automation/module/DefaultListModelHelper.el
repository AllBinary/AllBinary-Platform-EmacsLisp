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
;;;; package org.allbinary.input.automation.module

(defclass DefaultListModelHelper (JObject)
  ((f_defaultListModel :initform nil)
   (f_vector :initform nil)))

    
(defun DefaultListModelHelper.jnew_0 ()
  (let ((this (make-instance 'DefaultListModelHelper)))
    (DefaultListModelHelper.jinit_0 this)
    this))

(defun DefaultListModelHelper.jinit_0 (this)
    
    
  (let ()
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_vector) (BasicArrayListD.jnew_0))
        (setf (JR.lexicalField this 'f_defaultListModel) (DefaultListModel.jnew_0))))
  this)

    
(unless (fboundp 'jm_initDefaultModelList_0) (cl-defgeneric jm_initDefaultModelList_0 (this)))
(cl-defmethod jm_initDefaultModelList_0 ((this DefaultListModelHelper))
  (let (l_size l_moduleName l_index)
    (cl-block jreturn
        (setf (JR.lexicalField this 'f_defaultListModel) (DefaultListModel.jnew_0))
        (setf l_size (jm_size_0 (JR.lexicalField this 'f_vector)))
        (progn
            (setf l_index 0)
            (cl-block jbreak (while (< l_index l_size)
                (cl-block jcontinue
            (setf l_moduleName (jm_get_1 (JR.lexicalField this 'f_vector) l_index))
            (jm_addElement_1 (JR.lexicalField this 'f_defaultListModel) l_moduleName))
                (setf l_index (JR.i32 (+ l_index 1)))))))))

    
(unless (fboundp 'jm_getListModel_0) (cl-defgeneric jm_getListModel_0 (this)))
(cl-defmethod jm_getListModel_0 ((this DefaultListModelHelper))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn (JR.lexicalField this 'f_defaultListModel)))))

    
(unless (fboundp 'jm_add_1) (cl-defgeneric jm_add_1 (this p1)))
(cl-defmethod jm_add_1 ((this DefaultListModelHelper) l_string)
  (let ()
    (cl-block jreturn
        (jm_add_1 (JR.lexicalField this 'f_vector) l_string))))

    
(unless (fboundp 'jm_remove_1) (cl-defgeneric jm_remove_1 (this p1)))
(cl-defmethod jm_remove_1 ((this DefaultListModelHelper) l_string)
  (let ()
    (cl-block jreturn
        (jm_remove_1 (JR.lexicalField this 'f_vector) l_string))))


(JR.classPackage "DefaultListModelHelper" "org.allbinary.input.automation.module")

