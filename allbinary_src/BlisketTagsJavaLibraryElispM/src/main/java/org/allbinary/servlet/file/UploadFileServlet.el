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
;;;; package org.allbinary.servlet.file

(defclass UploadFileServlet (HttpServlet)
  ((f_logUtil :initform nil)
   (f_commonStrings :initform nil)
   (f_requestHashMap :initform nil)
   (f_fileName :initform nil)))

(defun UploadFileServlet.jnew_0 ()
  (let ((this (make-instance 'UploadFileServlet)))
    (UploadFileServlet.jinit_0 this)
    this))

(defun UploadFileServlet.jinit_0 (this)
  (JR.superInit "HttpServlet" 0 this)
    (setf (slot-value this 'f_logUtil) (LogUtil.jm_getInstance_0))
    (setf (slot-value this 'f_commonStrings) (CommonStrings.jm_getInstance_0))
    
    
  this)

    
(unless (fboundp 'jm_processRequest_2) (cl-defgeneric jm_processRequest_2 (this p1 p2)))
(cl-defmethod jm_processRequest_2 ((this UploadFileServlet) l_request l_response)
  (let (l_isError l_inputStream l_filePath l_hashMap l_authenticationHelper)
    (cl-block jreturn
        (setf l_isError nil)
        (setf l_inputStream nil)
        (unwind-protect (condition-case jcaught (progn
            (jm_init_1 (BlisketServletUtil.jm_getInstance_0) l_request)
            (setf (JR.lexicalField this 'f_requestHashMap) (jm_toHashMap_0 (MultipartRequestParams.jnew_1 l_request)))
            (setf l_filePath (jm_get_1 (JR.lexicalField this 'f_requestHashMap) (slot-value (FileUploadData.jm_getInstance_0) 'f_UPLOAD_TO_FILE_PATH)))
            (if (null l_filePath)
                (progn
                (setf l_isError t)
                (jm_sendError_1 l_response (HttpServletResponse.jstatic_SC_NOT_FOUND))
                (cl-return-from jreturn)))
            (setf l_hashMap (jm_createHashMap_0 (StdUtil.jm_getInstance_0)))
            (setf l_authenticationHelper (jm_getInstance_2 (AuthenticationHelperFactory.jnew_0) l_hashMap l_request))
            (if (jm_isAuthenticated_0 l_authenticationHelper)
                (progn
                (if (jm_isAuthorized_2 (AuthenticationHelperUtil.jm_getInstance_0) l_authenticationHelper l_filePath)
                    (progn
                    (jm_saveFile_1 this l_filePath)
                    (jm_setContentType_1 l_response "text/plain")
                    (jm_write_1 (jm_getOutputStream_0 l_response) (JR.getBytes "OK!")))
                    (progn
                    (setf l_isError t)
                    (jm_sendError_2 l_response (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "You are not Authorized"))))
                (progn
                (setf l_isError t)
                (jm_sendError_2 l_response (HttpServletResponse.jstatic_SC_UNAUTHORIZED) "Please Login")))) (error (cond
 ((JR.catchMatches jcaught (quote (Exception ))) (let ((l_e (JR.caught jcaught)))
            (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_VIEWERROR))
                (progn
                (jm_put_4 (JR.lexicalField this 'f_logUtil) (slot-value (JR.lexicalField this 'f_commonStrings) 'f_EXCEPTION) this "processRequest()" l_e)))
            (setf l_isError t)
            (jm_sendError_1 l_response (HttpServletResponse.jstatic_SC_NOT_FOUND)))) (t (signal (car jcaught) (cdr jcaught))))))
            (progn
            (if (not l_isError)
                (progn
                (jm_close_1 (StreamUtil.jm_getInstance_0) (jm_getOutputStream_0 l_response))))
            (if (not (jm_close_1 (StreamUtil.jm_getInstance_0) l_inputStream))
                (progn
                nil)))))))

    
(unless (fboundp 'jm_saveFile_1) (cl-defgeneric jm_saveFile_1 (this p1)))
(cl-defmethod jm_saveFile_1 ((this UploadFileServlet) l_filePath)
  (let (l_fileOutputStream l_fileItem l_file l_stringBuffer l_byteArray)
    (cl-block jreturn
        (setf l_fileOutputStream nil)
        (unwind-protect (progn
            (setf l_fileItem (jm_get_1 (JR.lexicalField this 'f_requestHashMap) (slot-value (FileUploadData.jm_getInstance_0) 'f_FILE_DATA)))
            (if (and (not (null l_fileItem)) (> (jm_getSize_0 l_fileItem) 1))
                (progn
                (setf (JR.lexicalField this 'f_fileName) (jm_generateFileName_1 (HttpRequestUtil.jm_getInstance_0) (jm_getName_0 l_fileItem)))
                (if (or (JR.endsWith l_filePath "/") (JR.endsWith l_filePath (JR.unescape "\\\\")))
                    (progn
                    (setf l_filePath (JR.concat l_filePath (JR.lexicalField this 'f_fileName)))))
                (setf l_file (AbFile.jm_createAbFile_1 (JR.concat (URLGLOBALS.jm_getWebappPath_0) l_filePath)))
                (if (jm_contains_1 (LogConfigTypes.jstatic_LOGGING) (slot-value (LogConfigTypeFactory.jm_getInstance_0) 'f_HTTPREQUEST))
                    (progn
                    (setf l_stringBuffer (StringMaker.jnew_0))
                    (jm_append_1 l_stringBuffer "Uploaded File: ")
                    (jm_append_1 l_stringBuffer (JR.lexicalField this 'f_fileName))
                    (jm_append_1 l_stringBuffer " New File: ")
                    (jm_append_1 l_stringBuffer (jm_getPath_0 l_file))
                    (jm_putF_3 (JR.lexicalField this 'f_logUtil) (jm_toString_0 l_stringBuffer) this "saveFile()")))
                (HttpFileUploadUtil.jm_log_1 l_fileItem)
                (setf l_byteArray (jm_get_0 l_fileItem))
                (if (jm_isFile_0 l_file)
                    (progn
                    (jm_delete_0 l_file)
                    (jm_createNewFile_0 l_file)))
                (setf l_fileOutputStream (AbFileOutputStream.jm_createFromAbFile_1 l_file))
                (jm_write_1 l_fileOutputStream l_byteArray))))
            (progn
            (if (not (null l_fileOutputStream))
                (progn
                (jm_close_0 l_fileOutputStream))))))))

    
(unless (fboundp 'jm_doGet_2) (cl-defgeneric jm_doGet_2 (this p1 p2)))
(cl-defmethod jm_doGet_2 ((this UploadFileServlet) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_doPost_2) (cl-defgeneric jm_doPost_2 (this p1 p2)))
(cl-defmethod jm_doPost_2 ((this UploadFileServlet) l_request l_response)
  (let ()
    (cl-block jreturn
        (jm_processRequest_2 this l_request l_response))))

    
(unless (fboundp 'jm_getServletInfo_0) (cl-defgeneric jm_getServletInfo_0 (this)))
(cl-defmethod jm_getServletInfo_0 ((this UploadFileServlet))
  (let ()
    (cl-block jreturn
        (cl-return-from jreturn "Upload Cloud Files"))))
(JR.inheritStatics "UploadFileServlet" "HttpServlet")


(JR.classPackage "UploadFileServlet" "org.allbinary.servlet.file")

