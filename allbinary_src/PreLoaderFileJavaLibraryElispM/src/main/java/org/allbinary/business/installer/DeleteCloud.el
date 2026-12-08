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
;;;; package org.allbinary.business.installer

(defclass DeleteCloud (JObject)
  ((f_logUtil :initform nil)))

    
(defun DeleteCloud.jnew_0 ()
  (let ((this (make-instance 'DeleteCloud)))
    (DeleteCloud.jinit_0 this)
    this))

(defun DeleteCloud.jinit_0 (this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
  (let ()
    (cl-block jreturn nil))
  this)

    
(unless (fboundp 'jm_delete_3) (cl-defgeneric jm_delete_3 (this p1 p2 p3)))
(cl-defmethod jm_delete_3 ((this DeleteCloud) l_prePath l_current l_total)
  (let (l_stringBuffer l_path l_file l_fileBasicArrayList l_size l_portion l_start l_end l_nextFile l_index)
    (cl-block jreturn
        (condition-case jcaught (progn
            (if (jm_isType_1 (AbIOSystem.jm_getInstance_0) "com.vobject.appengine.java.io")
                (progn
                (setf l_stringBuffer (StringMaker.jnew_0))
                (jm_append_1 l_stringBuffer (URLGLOBALS.jm_getWebappPath_0))
                (jm_append_1 l_stringBuffer l_prePath)
                (setf l_path (AbPath.jnew_2 (jm_toString_0 l_stringBuffer) (slot-value (StringUtil.jm_getInstance_0) 'f_EMPTY_STRING)))
                (setf l_file (AbFile.jm_createAbFileFromAbPath_1 l_path))
                (setf l_fileBasicArrayList (jm_search_2 (Directory.jm_getInstance_0) l_file t))
                (setf l_size (jm_size_0 l_fileBasicArrayList))
                (jm_delete_2 l_stringBuffer 0 (jm_length_0 l_stringBuffer))
                (jm_append_1 l_stringBuffer "Searched: ")
                (jm_append_1 l_stringBuffer (jm_toFileSystemString_0 l_path))
                (jm_append_1 l_stringBuffer " BasicArrayList: ")
                (jm_appendint_1 l_stringBuffer l_size)
                (setf l_portion (JR.i32 (+ (JR.idiv l_size l_total) 1)))
                (setf l_start (JR.i32 (* l_portion l_current)))
                (setf l_end (JR.i32 (+ l_start l_portion)))
                (if (> l_end l_size)
                    (progn
                    (setf l_end l_size)))
                (jm_append_1 l_stringBuffer " Section: ")
                (jm_appendint_1 l_stringBuffer l_start)
                (jm_append_1 l_stringBuffer " - ")
                (jm_appendint_1 l_stringBuffer l_end)
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "initialize()")
                (setf l_nextFile nil)
                (progn
                    (setf l_index l_start)
                    (cl-block jbreak (while (< l_index l_end)
                        (cl-block jcontinue
                    (setf l_nextFile (jm_get_1 l_fileBasicArrayList l_index))
                    (condition-case jcaught (progn
                        (if (< (jm_indexOf_1 (jm_getPath_0 l_nextFile) (slot-value (FileUploadData.jm_getInstance_0) 'f_FILE)) 0)
                            (progn
                            (jm_delete_0 l_nextFile)))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
                        nil)) (t (signal (car jcaught) (cdr jcaught)))))))
                        (setf l_index (JR.i32 (+ l_index 1))))))
                (jm_putF_3 (JR.lexicalField this 'f_logUtil) "Deleted Files From Cloud" this "initialize()")))
            (cl-return-from jreturn t)) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (jm_put_4 (JR.lexicalField this 'f_logUtil) "Unable to copy installer files into cloud" this "initialize()" l_e)
            (cl-return-from jreturn nil))) (t (signal (car jcaught) (cdr jcaught)))))))))


(JR.classPackage "DeleteCloud" "org.allbinary.business.installer")

